From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustlings: init at 6.2.0
Date: Thu, 15 Aug 2024 21:50:03 +0000
Message-ID: <334610.rc1719046601@nixpkgs.nixlore.dev>
In-Reply-To: <334610.rc1718954825@nixpkgs.nixlore.dev>
References: <334610@nixpkgs.nixlore.dev> <334610.rc1718954825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334610#discussion_r1719046601
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustlings/package.nix b/pkgs/by-name/ru/rustlings/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    cargo
> +    rustc

Done!
