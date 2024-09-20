From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoppscotch: 24.3.3-1 -> 24.8.1-0
Date: Fri, 20 Sep 2024 15:20:32 +0000
Message-ID: <340777.rc1768808706@nixpkgs.nixlore.dev>
In-Reply-To: <340777.patch.bde8bfd131bb@nixpkgs.nixlore.dev>
References: <340777@nixpkgs.nixlore.dev> <340777.patch.bde8bfd131bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340777#discussion_r1768808706
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoppscotch/package.nix b/pkgs/by-name/ho/hoppscotch/package.nix
> @@ -34,41 +39,56 @@ let
>      '';
>      homepage = "https://hoppscotch.com";
>      downloadPage = "https://hoppscotch.com/downloads";
> -    changelog = "https://hoppscotch.com/changelog";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ DataHearth ];
> +    changelog = "https://github.com/hoppscotch/hoppscotch/releases/tag/2024.8.1";

The version here should have been dynamic with some string interpolation on the `version` binding.
