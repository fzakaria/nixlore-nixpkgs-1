From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: suport "all" in galliumDrivers and vulkanDrivers; purge enableOpenCL
Date: Mon, 18 Dec 2023 12:11:50 +0000
Message-ID: <274479.c1860324818@nixpkgs.nixlore.dev>
In-Reply-To: <274479@nixpkgs.nixlore.dev>
References: <274479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274479#issuecomment-1860324818
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding OpenCL, [Clover is slated for deletion](https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/19385) and Ubuntu for example no longer ships it. Should we follow suit and not build clover by default? I'm not sure if clover is actually usable in the first place as I never got it to work. Rusticl still requires `RUSTICL_ENABLE=iris,radeonsi,r600` depending on your GPU, though...
