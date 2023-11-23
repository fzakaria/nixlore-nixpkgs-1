From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-generator: 2018-03-15 -> 2023-11-15
Date: Thu, 23 Nov 2023 09:48:33 +0000
Message-ID: <267652.rc1403141773@nixpkgs.nixlore.dev>
In-Reply-To: <267652.patch.7333ef5b8f73@nixpkgs.nixlore.dev>
References: <267652@nixpkgs.nixlore.dev> <267652.patch.7333ef5b8f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267652#discussion_r1403141773
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/edid-generator/default.nix b/pkgs/tools/misc/edid-generator/default.nix
> @@ -1,47 +1,68 @@
>  { lib
>  , stdenv
>  , fetchFromGitHub
> +, fetchpatch

now you can drop this again :-)
