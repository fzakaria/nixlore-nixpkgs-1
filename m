From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edirect: init at 23.6.20250307
Date: Mon, 17 Mar 2025 18:12:02 +0000
Message-ID: <390723.rc1999365649@nixpkgs.nixlore.dev>
In-Reply-To: <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
References: <390723@nixpkgs.nixlore.dev> <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390723#discussion_r1999365649
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -30,14 +30,14 @@
> [...]
>  
>     If `github` begins with a numeral, `handle` should be prefixed with an underscore.
>     ```nix
>     _1example = {
> -     github = "1example";
> +   github = "1example";
>     };
>     ```

Please remove the formatting of this part to only have the block where you are declaring yourself :sweat_smile:
