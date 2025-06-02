From: "eboskma" <eboskma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libgourou: 0.8.2 -> 0.8.7
Date: Mon, 02 Jun 2025 09:54:24 +0000
Message-ID: <411429.rc2120627385@nixpkgs.nixlore.dev>
In-Reply-To: <411429.rc2116812729@nixpkgs.nixlore.dev>
References: <411429@nixpkgs.nixlore.dev> <411429.rc2116812729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411429#discussion_r2120627385
X-GitHub-Login: eboskma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/updfparser/package.nix b/pkgs/by-name/up/updfparser/package.nix
> @@ -6,13 +6,12 @@
>  
>  stdenv.mkDerivation rec {
>    name = "updfparser";
> -  version = "unstable-2023-08-08";
> -  rev = "c5ce75b9eea8ebb2746b13eeb0f335813c615115";
> +  version = "unstable-2024-03-24";

Ah, I did not know that. I have updated it.
