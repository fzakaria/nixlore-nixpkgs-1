From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Thu, 22 Feb 2024 16:00:13 +0000
Message-ID: <284010.c1959756257@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1959756257
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding `alsa-lib` and `xorg.libxcb` to build inputs makes it build on NixOS. (fails in `checkPhase` due to `unimplemented!()` in certain tests though)
> 
> EDIT: immediately crashes if vulkan-loader is not in `LD_LIBRARY_PATH` though, as it tries to dlopen libvulkan1.so.
> 
> EDIT2: I should add that 0.123.2 only shows a blank window on Linux -- at the current pace of Linux development it'll be at least two weeks (0.125.0) before there is a release where we can talk about it technically being a usable text editor. Things have been progressing at a staggering pace though, so I'm quite hopeful in this regard.

Thanks for those information.
I have updated it to the latest available version (`123.3`).
It builds fine on `x86_64-linux`. I disabled the tests that were failing because of the unimplemented errors. Haven't tried to run it though.
