From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Thu, 14 Dec 2023 17:04:33 +0000
Message-ID: <272395.rc1426999305@nixpkgs.nixlore.dev>
In-Reply-To: <272395.patch.fc2d26939d28@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev> <272395.patch.fc2d26939d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#discussion_r1426999305
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/README.md b/pkgs/test/nixpkgs-check-by-name/README.md
> @@ -8,16 +8,10 @@ This is part of the implementation of [RFC 140](https://github.com/NixOS/rfcs/pu
> 
>  This API may be changed over time if the CI workflow making use of it is adjusted to deal with the change appropriately.
> 
> -- Command line: `nixpkgs-check-by-name <NIXPKGS>`
> +- Command line: `nixpkgs-check-by-name [--base <BASE_NIXPKGS>] <NIXPKGS>`
>  - Arguments:
> +  - `<BASE_NIXPKGS>`: The path to the Nixpkgs to check against

If not specified, ...
