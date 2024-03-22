From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.containers.cdi.dynamic.nvidia: EGL broken
Date: Fri, 22 Mar 2024 19:55:15 +0000
Message-ID: <297537.c2015809458@nixpkgs.nixlore.dev>
In-Reply-To: <297537@nixpkgs.nixlore.dev>
References: <297537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297537#issuecomment-2015809458
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>         "containerPath": "/run/opengl-driver/share/glvnd/egl_vendor.d/10_nvidia.json",

For my current use-case I think this is the thing, so yes. Of course we still need to ensure that the _closure_ is included in the container, including the symlink targets

>  On the nixos side though, we should be adding /run/opengl-driver/share to XDG_DATA_DIRS.

I'm pretty sure we do do that for libglvnd somehow, but I'd need to search for the concrete rreferences
