From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpuinfo: init at 0-unstable-2024-06-02
Date: Tue, 02 Jul 2024 01:08:14 +0000
Message-ID: <323890.rc1661683782@nixpkgs.nixlore.dev>
In-Reply-To: <323890.patch.5e414b8800f4@nixpkgs.nixlore.dev>
References: <323890@nixpkgs.nixlore.dev> <323890.patch.5e414b8800f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323890#discussion_r1661683782
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpuinfo/package.nix b/pkgs/by-name/cp/cpuinfo/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  cmakeFlags = [
> +    "-DUSE_SYSTEM_GOOGLETEST=1"
> +    "-DUSE_SYSTEM_GOOGLEBENCHMARK=1"
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {

Currnetly, use `with lib` in meta is not recommanded. Maybe you could change like this  https://github.com/NixOS/nixpkgs/pull/323762#discussion_r1660969384
