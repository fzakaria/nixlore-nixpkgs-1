From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Tue, 06 Aug 2024 17:05:00 +0000
Message-ID: <286496.rc1705863948@nixpkgs.nixlore.dev>
In-Reply-To: <286496.patch.9522662d2d4e@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.patch.9522662d2d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1705863948
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nf-core/default.nix b/pkgs/development/python-modules/nf-core/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  pre-commit,
> +  prompt-toolkit,
> +  pytest,
> +  pytest-workflow,
> +  pyyaml,
> +  questionary,
> +  # NOTE Not going to support as it requires 10+ packages and is a niche feature
> +  # refgenie

I'm not sure I understand this comment. You think that adding this dependency is not worth it? Or did you mean that you'd need to package 10+ more dependencies of this `refgenie` dependency in order to make this niche feature work?
