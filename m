From: "Shobhit0109" <Shobhit0109@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mpv failed to start
Date: Sun, 15 Sep 2024 15:10:56 +0000
Message-ID: <337428.c2351631840@nixpkgs.nixlore.dev>
In-Reply-To: <337428@nixpkgs.nixlore.dev>
References: <337428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337428#issuecomment-2351631840
X-GitHub-Login: Shobhit0109
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem: No audio in the mpv using nix flakes.

command:  nix shell nixpkgs#mpv --command mpv "https://www.youtube.com/watch?v=scuyV9czoy0&list=RDscuyV9czoy0

Logs: 
Resuming playback. This behavior can be disabled with --no-resume-playback.
Not seekable, but enabling seeking on user request.
Not seekable, but enabling seeking on user request.
Not seekable, but enabling seeking on user request.
Not seekable, but enabling seeking on user request.
 (+) Video --vid=1 (*) (h264 1280x720 60.000fps)
 (+) Audio --aid=1 --alang=eng (*) (opus 2ch 48000Hz)
     Subs  --sid=1 --slang=en 'English' (webvtt) (external)
     Subs  --sid=2 --slang=hi 'Hindi' (webvtt) (external)
     Subs  --sid=3 --slang=hi-orig 'Hindi (Original)' (webvtt) (external)
File tags:
 Uploader: Lofi Tape
 Channel_URL: https://www.youtube.com/channel/UCOjk6zmyuAtS3MOJ96GB0Sg
[vo/gpu/drm] VT_GETMODE failed: Inappropriate ioctl for device
[vo/gpu/drm] Failed to set up VT switcher. Terminal switching will be unavailable.
[vo/gpu/opengl] Failed to get EGL display.
[vo/gpu] Failed to setup EGL.
[vo/gpu] Failed to commit atomic request: No such file or directory
[vo/gpu-next/drm] Can't handle VT release - signal already used
[vo/gpu-next/drm] Failed to set up VT switcher. Terminal switching will be unavailable.
[vo/gpu-next/opengl] Failed to get EGL display.
[vo/gpu-next] Failed to setup EGL.
[vo/gpu-next] Failed to commit atomic request: Success
Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory
[vo/vdpau] Error when calling vdp_device_create_x11: 1
[ffmpeg] AVHWDeviceContext: Cannot load libcuda.so.1
[ffmpeg] AVHWDeviceContext: Could not dynamically load CUDA
[vaapi] libva: dlopen of /usr/lib/x86_64-linux-gnu/dri/iHD_drv_video.so failed: libigdgmm.so.12: cannot open shared object file: No such file or directory
[vaapi] libva: /usr/lib/x86_64-linux-gnu/dri/i965_drv_video.so init failed
Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory
AO: [pipewire] 48000Hz stereo 2ch floatp
VO: [wlshm] 1280x720 yuv420p

        Title: In Aankho Me Tum Jab Se Ho Gye Gum 2022 Lofi Version Song | Lofi Tape | Jodha Akbar Zee tv
Saving state.
Exiting... (Quit)

Screenshot:
![image](https://github.com/user-attachments/assets/9173fae2-49f7-477b-8101-6b4d34445c79)


Additional system info: I have both intel & nvidia gpu
