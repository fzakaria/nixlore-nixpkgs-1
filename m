From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpt4all: 3.4.2 -> 3.9.0
Date: Thu, 06 Feb 2025 14:51:56 +0000
Message-ID: <372723.rc1944867400@nixpkgs.nixlore.dev>
In-Reply-To: <372723.rc1944286667@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev> <372723.rc1944286667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723#discussion_r1944867400
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/string-view-lite/package.nix b/pkgs/by-name/st/string-view-lite/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {

see: https://github.com/NixOS/nixpkgs/pull/372723/files#r1944832284
