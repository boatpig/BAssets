return {
  enabled = true,
  kinds = {
    background = { default = "shader_media\\background.gif", fallbacks = { "shader_media\\background.png" }, variants = {} },
    -- v3_60hz has 480 frames of a 63.7s shader cycle. Natural playback needs
    -- fps ~= 480/63.7 = 7.5 so the shader-time compression is 1.00x. Previous
    -- fps=15 ran it at 2x shader-time (still faster than the shipped 12fps GIF
    -- which ran at 8x). fps=8 gets it to 60s wall-clock per loop, essentially
    -- natural. interpolate=true blends adjacent frames so the low playback fps
    -- does not look choppy on a 60Hz refresh.
    background_detail = { default = "shader_media\\v3_60hz\\background_detail.gif", fallbacks = { "shader_media\\background_detail.gif", "shader_media\\background_detail.png" }, variants = {}, master_fps = 60, fps = 8, interpolate = true, loop = "loop" },
    -- Card-local effects are selected from the compact generated atlases in
    -- resources\textures\generated. The old files formerly listed here were
    -- complete Jimbo-card renders and must never be substituted on another
    -- card.
    splash = { default = "shader_media\\v3_60hz\\splash_intro.gif", intro_default = "shader_media\\v3_60hz\\splash_intro.gif", loop_default = "shader_media\\v3_60hz\\splash_loop.gif", intro_fallbacks = { "shader_media\\splash.gif" }, loop_fallbacks = { "shader_media\\splash_loop.gif" }, fallbacks = { "shader_media\\splash.png" }, variants = {}, master_fps = 60, fps = 15, intro_fps = 15, interpolate = true, loop = "auto" },
  },
}
