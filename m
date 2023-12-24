From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] addOpenGLRunpath: deprecate
Date: Sun, 24 Dec 2023 20:41:39 +0000
Message-ID: <275241.rc1435877331@nixpkgs.nixlore.dev>
In-Reply-To: <275241@nixpkgs.nixlore.dev>
References: <275241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275241#discussion_r1435877331
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix

We should just rename the existing hook into `autoAddDriverRunpathHook`, and make `autoAddOpenGLRunpath = final.autoAddDriverRunpathHook` an alias.

If don't mind, it'd be nice to also move the hook from `cudaPackages` to the top-level

Thanks
