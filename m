From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 23 Dec 2024 18:45:51 +0000
Message-ID: <367695.c2560154976@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2560154976
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maintaining a separate HIP only compiler might require maintaining significant cmakefile patches to get it to be used, but if you can work out a way to do this that isn't maintenance hell that's great.

Solus does this and we didn't have to use any patches. Most of the work done was figuring out the environment variables to tell CMake and/or HIPCC what our intended HIP compiler is. The only thing I'm worrying about is locating sysroots due to non-standard installation prefix, but other than that Solus's experience shows that this is definitely doable.
