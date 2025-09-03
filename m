From: "mactep" <mactep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/orca-slicer: does not run on gpu
Date: Wed, 03 Sep 2025 17:41:51 +0000
Message-ID: <387526.c3250178835@nixpkgs.nixlore.dev>
In-Reply-To: <387526@nixpkgs.nixlore.dev>
References: <387526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387526#issuecomment-3250178835
X-GitHub-Login: mactep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `__GLX_VENDOR_LIBRARY_NAME=mesa __EGL_VENDOR_LIBRARY_FILENAMES=/run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json MESA_LOADER_DRIVER_OVERRIDE=zink` or `GBM_BACKEND=dri` made it work for me.
