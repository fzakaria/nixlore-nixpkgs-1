From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: teamspeak5_client
Date: Sun, 14 Jul 2024 21:29:18 +0000
Message-ID: <327103.c2227488277@nixpkgs.nixlore.dev>
In-Reply-To: <327103@nixpkgs.nixlore.dev>
References: <327103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327103#issuecomment-2227488277
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the build is now successful.

I built and tested the executable with the following command:
```console
[user@system:~]$ nix run 'nixpkgs#nixpkgs-review' pr https://github.com/NixOS/nixpkgs/pull/327186
```
Likewise, an automatic [comment has been posted in Pull Request #327186](https://github.com/NixOS/nixpkgs/pull/327186#issuecomment-2227481227) via:
```console
nix run 'nixpkgs#nixpkgs-review' post-result
```
Running the `TeamSpeak` executable produced the following output:
```console
[nix-shell:~/.cache/nixpkgs-review/pr-327186-3]$ TeamSpeak

Gtk-Message: 22:46:46.906: Failed to load module "appmenu-gtk-module"
[0714/224646.914517:WARNING:policy_logger.cc(148)] :components/enterprise/browser/controller/chrome_browser_cloud_management_controller.cc(88) Could not create policy manager as CBCM is not enabled.
[0714/224646.923031:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224646.923141:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224646.923176:ERROR:gl_display.cc(795)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[0714/224646.923244:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224646.923283:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224646.923314:ERROR:gl_display.cc(795)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[0714/224646.923343:ERROR:gl_display.cc(829)] Initialization of all EGL display types failed.
[0714/224646.923377:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[0714/224646.923449:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224646.923486:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224646.923516:ERROR:gl_display.cc(795)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[0714/224646.923568:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224646.923603:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224646.923632:ERROR:gl_display.cc(795)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[0714/224646.923669:ERROR:gl_display.cc(829)] Initialization of all EGL display types failed.
[0714/224646.923699:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[0714/224646.924575:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization

(TeamSpeak:22139): GLib-GIO-CRITICAL **: 22:46:47.683: g_settings_schema_source_lookup: assertion 'source != NULL' failed
[0714/224647.696939:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224647.697041:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224647.697080:ERROR:gl_display.cc(795)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[0714/224647.697146:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224647.697186:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224647.697229:ERROR:gl_display.cc(795)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[0714/224647.697261:ERROR:gl_display.cc(829)] Initialization of all EGL display types failed.
[0714/224647.697297:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[0714/224647.697374:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224647.697413:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224647.697444:ERROR:gl_display.cc(795)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[0714/224647.697500:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224647.697539:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224647.697569:ERROR:gl_display.cc(795)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[0714/224647.697599:ERROR:gl_display.cc(829)] Initialization of all EGL display types failed.
[0714/224647.697627:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[0714/224647.698441:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization
[0714/224647.707199:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 0: Internal Vulkan error (-3): Initialization of an object could not be completed for implementation-specific reasons, in ../../third_party/angle/src/libANGLE/renderer/vulkan/RendererVk.cpp, initialize:1728.
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 0: Internal Vulkan error (-3): Initialization of an object could not be completed for implementation-specific reasons, in ../../third_party/angle/src/libANGLE/renderer/vulkan/RendererVk.cpp, initialize:1728.
[0714/224647.707294:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Internal Vulkan error (-3): Initialization of an object could not be completed for implementation-specific reasons, in ../../third_party/angle/src/libANGLE/renderer/vulkan/RendererVk.cpp, initialize:1728.
[0714/224647.707333:ERROR:gl_display.cc(795)] eglInitialize SwANGLE failed with error EGL_NOT_INITIALIZED
[0714/224647.707376:ERROR:gl_display.cc(829)] Initialization of all EGL display types failed.
[0714/224647.707409:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[0714/224647.707625:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 0: Internal Vulkan error (-3): Initialization of an object could not be completed for implementation-specific reasons, in ../../third_party/angle/src/libANGLE/renderer/vulkan/RendererVk.cpp, initialize:1728.
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 0: Internal Vulkan error (-3): Initialization of an object could not be completed for implementation-specific reasons, in ../../third_party/angle/src/libANGLE/renderer/vulkan/RendererVk.cpp, initialize:1728.
[0714/224647.707676:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Internal Vulkan error (-3): Initialization of an object could not be completed for implementation-specific reasons, in ../../third_party/angle/src/libANGLE/renderer/vulkan/RendererVk.cpp, initialize:1728.
[0714/224647.707708:ERROR:gl_display.cc(795)] eglInitialize SwANGLE failed with error EGL_NOT_INITIALIZED
[0714/224647.707737:ERROR:gl_display.cc(829)] Initialization of all EGL display types failed.
[0714/224647.707766:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[0714/224647.708591:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization
[0714/224648.095862:INFO:CONSOLE(2)] "Notification Settings loaded. [object Object],[object Object],[object Object],[object Object],[object Object],[object Object],[object Object],[object Object]", source: tsui://default/main.js (2)
[0714/224648.096015:INFO:CONSOLE(2)] "Message Notification settings loaded. [object Object],[object Object],[object Object],[object Object],[object Object],[object Object],[object Object],[object Object]", source: tsui://default/main.js (2)
[0714/224648.096122:INFO:CONSOLE(2)] "Whisper Settings loaded.", source: tsui://default/main.js (2)
[0714/224648.420848:INFO:CONSOLE(2)] "Restoring previously opened activities:  [object Object]", source: tsui://default/main.js (2)
[0714/224648.757529:INFO:CONSOLE(2)] "analytics :: heartbeat", source: tsui://default/main.js (2)
[0714/224648.758575:INFO:CONSOLE(2)] "default device changed: -none- to Default", source: tsui://default/main.js (2)
[0714/224648.758700:INFO:CONSOLE(2)] "default device changed: -none- to Default", source: tsui://default/main.js (2)
AA alsa_output.usb-SteelSeries_Arctis_Pro_Wireless-00.mono-chat 5
ALSA lib pcm.c:2792:(snd_pcm_open_noupdate) Unknown PCM alsa_output.usb-SteelSeries_Arctis_Pro_Wireless-00.mono-chat
[0714/224648.845124:INFO:CONSOLE(2)] "Error detail: 0 device [object Object]", source: tsui://default/main.js (2)
[0714/224648.845660:INFO:CONSOLE(2)] "Connecting to homebase chat system, homebaseData: [object Object]", source: tsui://default/main.js (2)
[0714/224648.862075:INFO:CONSOLE(2)] "Uncaught (in promise) [object Object]", source: tsui://default/main.js (2)
AA plughw:2,1 5
AA plughw:2,0 5
[0714/224651.364103:INFO:CONSOLE(2)] "Error detail: 0 aec [object Object]", source: tsui://default/main.js (2)
[0714/224651.364209:INFO:CONSOLE(2)] "Error detail: 0 agc [object Object]", source: tsui://default/main.js (2)
[0714/224651.364250:INFO:CONSOLE(2)] "Error detail: 0 agc_experimental_mode [object Object]", source: tsui://default/main.js (2)
[0714/224651.364277:INFO:CONSOLE(2)] "Error detail: 0 comfort_noise_enabled [object Object]", source: tsui://default/main.js (2)
[0714/224651.364295:INFO:CONSOLE(2)] "Error detail: 0 comfort_noise_volume_db [object Object]", source: tsui://default/main.js (2)
[0714/224651.364316:INFO:CONSOLE(2)] "Error detail: 0 device [object Object]", source: tsui://default/main.js (2)
[0714/224651.364334:INFO:CONSOLE(2)] "Error detail: 0 echo_reduction_ducking [object Object]", source: tsui://default/main.js (2)
[0714/224651.364447:INFO:CONSOLE(2)] "Error detail: 1 agc [object Object]", source: tsui://default/main.js (2)
[0714/224651.364472:INFO:CONSOLE(2)] "Error detail: 1 denoise [object Object]", source: tsui://default/main.js (2)
[0714/224651.364489:INFO:CONSOLE(2)] "Error detail: 1 denoiser_level [object Object]", source: tsui://default/main.js (2)
[0714/224651.364500:INFO:CONSOLE(2)] "Error detail: 1 device [object Object]", source: tsui://default/main.js (2)
[0714/224651.364515:INFO:CONSOLE(2)] "Error detail: 1 typing_suppression [object Object]", source: tsui://default/main.js (2)
[0714/224651.364532:INFO:CONSOLE(2)] "Error detail: 1 vad [object Object]", source: tsui://default/main.js (2)
[0714/224651.364553:INFO:CONSOLE(2)] "Error detail: 1 vad_extrabuffersize [object Object]", source: tsui://default/main.js (2)
[0714/224651.364571:INFO:CONSOLE(2)] "Error detail: 1 vad_mode [object Object]", source: tsui://default/main.js (2)
[0714/224651.364706:INFO:CONSOLE(2)] "Error detail: 1 voiceactivation_level [object Object]", source: tsui://default/main.js (2)
[0714/224651.371028:INFO:CONSOLE(2)] "Connection: Error setting audio: [object Object]", source: tsui://default/main.js (2)
[0714/224651.375348:INFO:CONSOLE(2)] "Uncaught (in promise) [object Object]", source: tsui://default/main.js (2)
[0714/224651.597477:INFO:CONSOLE(2)] "setServerIconUrlCacheValue: Invalid parameter: iconUrl", source: tsui://default/main.js (2)
[0714/224651.761694:INFO:CONSOLE(2)] "setServerIconUrlCacheValue: Invalid parameter: iconUrl", source: tsui://default/main.js (2)
[0714/224652.015892:INFO:CONSOLE(2)] "Uncaught (in promise) [object Object]", source: tsui://default/main.js (2)
[0714/224652.062143:INFO:CONSOLE(2)] "setServerIconUrlCacheValue: Invalid parameter: iconUrl", source: tsui://default/main.js (2)

[0714/224657.112731:INFO:CONSOLE(0)] "Uncaught (in promise) [object Object]", source: tsui://default/index.html#/connection8/server2?mode=,Info (0)
pool dtor
```
There are some messages regarding _egl_, _angle_ and _Vulkan_, but since I haven't used the beta client for a long time, I don't know if they didn't exist before. I only noticed the build error because it was blocking my system update and at least that seems to be fixed now.

---

  Additional Info
The last error line `"Uncaught (in promise) [object Object]", source: tsui://…` above appeared after I tried to unmute my microphone from the USB headset. I think the beta client is not mature enough to be useful and can't get exclusive access to the microphone.

If I just open the beta client, go to `Settings->Audio` (no server connection) and then close the client, there is always a segmentation fault.
```console
Gtk-Message: 22:49:22.610: Failed to load module "appmenu-gtk-module"
[0714/224922.619186:WARNING:policy_logger.cc(148)] :components/enterprise/browser/controller/chrome_browser_cloud_management_controller.cc(88) Could not create policy manager as CBCM is not enabled.
[0714/224922.628486:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.628597:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.628632:ERROR:gl_display.cc(795)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[0714/224922.628697:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.628735:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.628766:ERROR:gl_display.cc(795)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[0714/224922.628795:ERROR:gl_display.cc(829)] Initialization of all EGL display types failed.
[0714/224922.628828:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[0714/224922.628900:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.628947:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.628978:ERROR:gl_display.cc(795)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[0714/224922.629030:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.629065:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.629094:ERROR:gl_display.cc(795)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[0714/224922.629121:ERROR:gl_display.cc(829)] Initialization of all EGL display types failed.
[0714/224922.629148:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[0714/224922.630031:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization

(TeamSpeak:22968): GLib-GIO-CRITICAL **: 22:49:22.853: g_settings_schema_source_lookup: assertion 'source != NULL' failed
[0714/224922.866867:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.866994:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.867035:ERROR:gl_display.cc(795)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[0714/224922.867120:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.867166:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.867203:ERROR:gl_display.cc(795)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[0714/224922.867237:ERROR:gl_display.cc(829)] Initialization of all EGL display types failed.
[0714/224922.867277:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[0714/224922.867369:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.867415:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.867450:ERROR:gl_display.cc(795)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[0714/224922.867515:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.867557:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[0714/224922.867591:ERROR:gl_display.cc(795)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[0714/224922.867624:ERROR:gl_display.cc(829)] Initialization of all EGL display types failed.
[0714/224922.867668:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[0714/224922.868841:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization
[0714/224922.879262:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 0: Internal Vulkan error (-3): Initialization of an object could not be completed for implementation-specific reasons, in ../../third_party/angle/src/libANGLE/renderer/vulkan/RendererVk.cpp, initialize:1728.
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 0: Internal Vulkan error (-3): Initialization of an object could not be completed for implementation-specific reasons, in ../../third_party/angle/src/libANGLE/renderer/vulkan/RendererVk.cpp, initialize:1728.
[0714/224922.879406:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Internal Vulkan error (-3): Initialization of an object could not be completed for implementation-specific reasons, in ../../third_party/angle/src/libANGLE/renderer/vulkan/RendererVk.cpp, initialize:1728.
[0714/224922.879442:ERROR:gl_display.cc(795)] eglInitialize SwANGLE failed with error EGL_NOT_INITIALIZED
[0714/224922.879480:ERROR:gl_display.cc(829)] Initialization of all EGL display types failed.
[0714/224922.879515:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[0714/224922.879749:ERROR:angle_platform_impl.cc(44)] Display.cpp:1038 (initialize): ANGLE Display::initialize error 0: Internal Vulkan error (-3): Initialization of an object could not be completed for implementation-specific reasons, in ../../third_party/angle/src/libANGLE/renderer/vulkan/RendererVk.cpp, initialize:1728.
ERR: Display.cpp:1038 (initialize): ANGLE Display::initialize error 0: Internal Vulkan error (-3): Initialization of an object could not be completed for implementation-specific reasons, in ../../third_party/angle/src/libANGLE/renderer/vulkan/RendererVk.cpp, initialize:1728.
[0714/224922.879796:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Internal Vulkan error (-3): Initialization of an object could not be completed for implementation-specific reasons, in ../../third_party/angle/src/libANGLE/renderer/vulkan/RendererVk.cpp, initialize:1728.
[0714/224922.879831:ERROR:gl_display.cc(795)] eglInitialize SwANGLE failed with error EGL_NOT_INITIALIZED
[0714/224922.879863:ERROR:gl_display.cc(829)] Initialization of all EGL display types failed.
[0714/224922.879894:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[0714/224922.880847:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization
[0714/224923.294176:INFO:CONSOLE(2)] "Notification Settings loaded. [object Object],[object Object],[object Object],[object Object],[object Object],[object Object],[object Object],[object Object]", source: tsui://default/main.js (2)
[0714/224923.294526:INFO:CONSOLE(2)] "Message Notification settings loaded. [object Object],[object Object],[object Object],[object Object],[object Object],[object Object],[object Object],[object Object]", source: tsui://default/main.js (2)
[0714/224923.294650:INFO:CONSOLE(2)] "Whisper Settings loaded.", source: tsui://default/main.js (2)
[0714/224923.546347:INFO:CONSOLE(2)] "Restoring previously opened activities:  [object Object]", source: tsui://default/main.js (2)
[0714/224923.903630:INFO:CONSOLE(2)] "analytics :: heartbeat", source: tsui://default/main.js (2)
[0714/224923.904685:INFO:CONSOLE(2)] "default device changed: -none- to Default", source: tsui://default/main.js (2)
[0714/224923.904844:INFO:CONSOLE(2)] "default device changed: -none- to Default", source: tsui://default/main.js (2)
AA alsa_output.usb-SteelSeries_Arctis_Pro_Wireless-00.mono-chat 5
ALSA lib pcm.c:2792:(snd_pcm_open_noupdate) Unknown PCM alsa_output.usb-SteelSeries_Arctis_Pro_Wireless-00.mono-chat
AA alsa_output.usb-SteelSeries_Arctis_Pro_Wireless-00.mono-chat 5
ALSA lib pcm.c:2792:(snd_pcm_open_noupdate) Unknown PCM alsa_output.usb-SteelSeries_Arctis_Pro_Wireless-00.mono-chat
[0714/224924.132003:INFO:CONSOLE(2)] "Error detail: 0 device [object Object]", source: tsui://default/main.js (2)
[0714/224924.132345:INFO:CONSOLE(2)] "Error detail: 0 device [object Object]", source: tsui://default/main.js (2)
[0714/224924.133235:INFO:CONSOLE(2)] "Connecting to homebase chat system, homebaseData: [object Object]", source: tsui://default/main.js (2)
[0714/224924.152632:INFO:CONSOLE(2)] "Uncaught (in promise) [object Object]", source: tsui://default/main.js (2)
[0714/224924.152680:INFO:CONSOLE(2)] "Uncaught (in promise) [object Object]", source: tsui://default/main.js (2)
AA plughw:2,1 5
AA plughw:2,0 5
[0714/224927.638003:INFO:CONSOLE(2)] "Error detail: 0 aec [object Object]", source: tsui://default/main.js (2)
[0714/224927.638054:INFO:CONSOLE(2)] "Error detail: 0 agc [object Object]", source: tsui://default/main.js (2)
[0714/224927.638098:INFO:CONSOLE(2)] "Error detail: 0 agc_experimental_mode [object Object]", source: tsui://default/main.js (2)
[0714/224927.638115:INFO:CONSOLE(2)] "Error detail: 0 comfort_noise_enabled [object Object]", source: tsui://default/main.js (2)
[0714/224927.638124:INFO:CONSOLE(2)] "Error detail: 0 comfort_noise_volume_db [object Object]", source: tsui://default/main.js (2)
[0714/224927.638136:INFO:CONSOLE(2)] "Error detail: 0 device [object Object]", source: tsui://default/main.js (2)
[0714/224927.638185:INFO:CONSOLE(2)] "Error detail: 0 echo_reduction_ducking [object Object]", source: tsui://default/main.js (2)
[0714/224927.638236:INFO:CONSOLE(2)] "Error detail: 1 agc [object Object]", source: tsui://default/main.js (2)
[0714/224927.638294:INFO:CONSOLE(2)] "Error detail: 1 denoise [object Object]", source: tsui://default/main.js (2)
[0714/224927.638323:INFO:CONSOLE(2)] "Error detail: 1 denoiser_level [object Object]", source: tsui://default/main.js (2)
[0714/224927.638337:INFO:CONSOLE(2)] "Error detail: 1 device [object Object]", source: tsui://default/main.js (2)
[0714/224927.638346:INFO:CONSOLE(2)] "Error detail: 1 typing_suppression [object Object]", source: tsui://default/main.js (2)
[0714/224927.638397:INFO:CONSOLE(2)] "Error detail: 1 vad [object Object]", source: tsui://default/main.js (2)
[0714/224927.638431:INFO:CONSOLE(2)] "Error detail: 1 vad_extrabuffersize [object Object]", source: tsui://default/main.js (2)
[0714/224927.638448:INFO:CONSOLE(2)] "Error detail: 1 vad_mode [object Object]", source: tsui://default/main.js (2)
[0714/224927.638457:INFO:CONSOLE(2)] "Error detail: 1 voiceactivation_level [object Object]", source: tsui://default/main.js (2)

[0714/224927.638539:INFO:CONSOLE(2)] "Connection Audio: Error Updating audio level: [object Object]", source: tsui://default/main.js (2)
Segmentation fault (Speicherabzug geschrieben)
```
This happens both in a KDE Wayland session and in X11. But I also think that it is simply a problem with the beta client and access to the audio devices.
