From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopls: build modernize and gofix binaries
Date: Tue, 11 Mar 2025 15:36:12 +0000
Message-ID: <388985.rc1989570982@nixpkgs.nixlore.dev>
In-Reply-To: <388985.patch.06d139683389@nixpkgs.nixlore.dev>
References: <388985@nixpkgs.nixlore.dev> <388985.patch.06d139683389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388985#discussion_r1989570982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopls/package.nix b/pkgs/by-name/go/gopls/package.nix
> @@ -23,8 +23,11 @@ buildGoModule rec {
>  
>    doCheck = false;
>  
> -  # Only build gopls, and not the integration tests or documentation generator.

Also that comment should stay so that not other tools are also build here
