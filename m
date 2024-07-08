From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-vaapi-driver: init fails
Date: Mon, 08 Jul 2024 22:03:17 +0000
Message-ID: <325376.c2215424593@nixpkgs.nixlore.dev>
In-Reply-To: <325376@nixpkgs.nixlore.dev>
References: <325376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325376#issuecomment-2215424593
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure
```
    153497:	calling init: /run/opengl-driver/lib/libcuda.so.1
    153497:	
    153497:	find library=libnvcuvid.so.1 [0]; searching
    153497:	 search path=/nix/store/gq34h8sdjc6g7sdxy86fz4anf04qciiy-pipewire-1.0.7-jack/lib		(LD_LIBRARY_PATH)
    153497:	  trying file=/nix/store/gq34h8sdjc6g7sdxy86fz4anf04qciiy-pipewire-1.0.7-jack/lib/libnvcuvid.so.1
    153497:	 search path=/run/opengl-driver/lib:/nix/store/a5vcvrkh1c2ng5kr584g3zw3991vnhks-libGL-1.7.0/lib:/nix/store/b4vsws23d37w6fpq9lgfnsqc5n4bfq19-gst-plugins-bad-1.24.3/lib		(RUNPATH from file /run/opengl-driver/lib/dri/nvidia_drv_video.so)
    153497:	  trying file=/run/opengl-driver/lib/libnvcuvid.so.1
    153497:	
    153497:	
    153497:	calling init: /run/opengl-driver/lib/libnvcuvid.so.1
    153497:	
      9711.265176103 [153497-153497] ../src/vabackend.c: 168                     init CUDA ERROR 'unknown error' (999)

    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_21 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_20 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_19 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_18 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_17 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_16 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_15 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_14 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_13 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_12 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_11 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_10 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_9 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_8 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_7 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_6 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_5 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_4 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_3 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_2 (fatal)
    153497:	/run/opengl-driver/lib/dri/nvidia_drv_video.so: error: symbol lookup error: undefined symbol: __vaDriverInit_1_1 (fatal)
libva info: Found init function __vaDriverInit_1_0
      9711.265235074 [153497-153497] ../src/vabackend.c:2188       __vaDriverInit_1_0 Initialising NVIDIA VA-API Driver: 40
      9711.265237765 [153497-153497] ../src/vabackend.c:2197       __vaDriverInit_1_0 Now have 0 (0 max) instances
      9711.265239987 [153497-153497] ../src/vabackend.c:2223       __vaDriverInit_1_0 Selecting Direct backend
```
