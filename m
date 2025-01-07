From: "mabl" <mabl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix gcc14
Date: Tue, 07 Jan 2025 08:05:04 +0000
Message-ID: <369729.c2574623100@nixpkgs.nixlore.dev>
In-Reply-To: <369729@nixpkgs.nixlore.dev>
References: <369729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369729#issuecomment-2574623100
X-GitHub-Login: mabl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What the status :
>     * but in 24.11 when you running the software is crashing after 5-10sec (have remove my profile to test but is same)
>       So i think if anyone can build this app in 25.05 to see if is running without issue ?

I just pulled the latest version of this MR and it works for me on 25.05 master. However, due to it being a Nvidia GPU on wayland I have to run it as `__GLX_VENDOR_LIBRARY_NAME=mesa __EGL_VENDOR_LIBRARY_FILENAMES=/run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json orca-slicer` or I don't see a 3D preview. That is a know issue, though.
