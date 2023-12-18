From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image/repart: build image with buildPackages
Date: Mon, 18 Dec 2023 22:08:55 +0000
Message-ID: <275283.c1861769960@nixpkgs.nixlore.dev>
In-Reply-To: <275283@nixpkgs.nixlore.dev>
References: <275283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275283#issuecomment-1861769960
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On Dec 18, 2023, at 22:48, Jared Baur ***@***.***> wrote:
> 
> Since the repart image is built on the build platform, use buildPackages to construct the image. This allows for systemd-repart images for cross-compiled nixos configurations to work properly.

I kinda feel like just using pkgs.callPackage instead of pkgs.buildPackages.callPackage here and instead putting stuff into nativeBuildInputs where necessary is better. I think it should work in this situation, at least.

That’s just what I’d personally prefer though, not sure what’s best practice here.

---

(also, testing my jank notification mail setup so this might not be posted as @2xsaiko, it should)
