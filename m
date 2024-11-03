From: "nbCloud91" <nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request_:_Apostrophe_3.1_=E2=86=92_3.2?=
Date: Sun, 03 Nov 2024 16:59:50 +0000
Message-ID: <353316.c2453496279@nixpkgs.nixlore.dev>
In-Reply-To: <353316@nixpkgs.nixlore.dev>
References: <353316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353316#issuecomment-2453496279
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this, with Wayland, the app fails to launch with this error:
```
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:763: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:794: FINISHME: support more multi-planar formats with DRM modifiers
Gdk-Message: 21:31:23.019: Error 71 (Protocol error) dispatching to Wayland display.
```

When I run `env WAYLAND_DISPLAY="" apostrophe`, the app runs all right. But the popup LaTeX previews and spell checking is not working.

I also notice a slight flicker, is this what you were referring to?
[Kooha-2024-11-03-22-13-05.webm](https://github.com/user-attachments/assets/240f79b6-149c-4429-9e03-d3e2d406199c)
