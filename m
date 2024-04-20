From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rnnoise: 2021-01-22 -> 0.2
Date: Sat, 20 Apr 2024 10:41:54 +0000
Message-ID: <305348.rc1573242325@nixpkgs.nixlore.dev>
In-Reply-To: <305348.rc1573212135@nixpkgs.nixlore.dev>
References: <305348@nixpkgs.nixlore.dev> <305348.rc1573212135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305348#discussion_r1573242325
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rnnoise/default.nix b/pkgs/development/libraries/rnnoise/default.nix
> @@ -1,16 +1,27 @@
> [...]
> +{ stdenv, lib, fetchFromGitHub, fetchurl, autoreconfHook }:
>  
>  stdenv.mkDerivation (rec {
>    pname = "rnnoise";
> -  version = "2021-01-22";
> +  version = "0.2";
>  
>    src = fetchFromGitHub {

Supporting both seemed extravagant. While I understand "Microsoft GitHub" is proprietary instance, I don't think it matters in case of nixpkgs. In fact [many packages](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20fetchFromGitHub&type=code) in nixpkgs utilise GitHub to host their source code.

I am more inclined to use a "universal" git instance (that can be either official GitLab or GitHub). This reduces the chances of downtimes than using a "personal" mirror of the organisation.

Their "GitHub mirror" seems to be pretty up to date in case of timely updates and releases.
