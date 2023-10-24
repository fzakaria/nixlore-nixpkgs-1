From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: bootstrap from CLISP on supported systems
Date: Tue, 24 Oct 2023 04:20:49 +0000
Message-ID: <263065.rc1369615327@nixpkgs.nixlore.dev>
In-Reply-To: <263065.patch.ea02d8a9a517@nixpkgs.nixlore.dev>
References: <263065@nixpkgs.nixlore.dev> <263065.patch.ea02d8a9a517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263065#discussion_r1369615327
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/bootstrap.nix b/pkgs/development/compilers/sbcl/bootstrap.nix
> @@ -2,31 +2,13 @@
> [...]
>      };
> -    aarch64-linux = {
> -      version = "1.3.16";
> -      system = "arm64-linux";
> -      sha256 = "0q1brz9c49xgdljzfx8rpxxnlwhadxkcy5kg0mcd9wnxygind1cl";
> -    };
>      armv7l-linux = {
>        version = "1.2.14";

I've been conservative in what I remove here but honestly I'd be curious to see if any of these odd platforms still compile at all. Is anybody even testing them?
