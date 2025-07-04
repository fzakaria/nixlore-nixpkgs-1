From: "cameroncuttingedge" <cameroncuttingedge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copybara: init at 20250501
Date: Fri, 04 Jul 2025 14:27:21 +0000
Message-ID: <422226.rc2185500457@nixpkgs.nixlore.dev>
In-Reply-To: <422226.rc2184721508@nixpkgs.nixlore.dev>
References: <422226@nixpkgs.nixlore.dev> <422226.rc2184721508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422226#discussion_r2185500457
X-GitHub-Login: cameroncuttingedge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copybara/package.nix b/pkgs/by-name/co/copybara/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          git
> +          gnused
> +          gnugrep
> +          gawk
> +          which
> +        ]

Thanks for the review 😄
