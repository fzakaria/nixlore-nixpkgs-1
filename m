From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sourcehut: update all components
Date: Wed, 07 Feb 2024 13:51:24 +0000
Message-ID: <286993.rc1481507161@nixpkgs.nixlore.dev>
In-Reply-To: <286993.rc1481473304@nixpkgs.nixlore.dev>
References: <286993@nixpkgs.nixlore.dev> <286993.rc1481473304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286993#discussion_r1481507161
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/core.nix b/pkgs/applications/version-management/sourcehut/core.nix
> @@ -37,7 +37,7 @@ buildPythonPackage rec {
>      owner = "~sircmpwn";
>      repo = "core.sr.ht";
>      rev = version;
> -    sha256 = "sha256-T9yewweqnWL3IW5PHGyAcsIWCGn1ayK2rwrHVukYpgE=";
> +    sha256 = "sha256-YIoKOiTi/9X4bSiG+GvnwzvKYhbfywrv/dTjxaJOOTQ=";

Thanks for the review! Fixed all instances :+1:
