From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeefPlugins.waveform-seekbar: init at 0-unstable-2024-11-13
Date: Thu, 03 Jul 2025 19:56:09 +0000
Message-ID: <391936.rc2183653881@nixpkgs.nixlore.dev>
In-Reply-To: <391936.patch.39da307879ad@nixpkgs.nixlore.dev>
References: <391936@nixpkgs.nixlore.dev> <391936.patch.39da307879ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391936#discussion_r2183653881
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5825,6 +5825,17 @@
> [...]
> +    github = "deudz";
> +    githubId = 77695632;
> +    keys = [
> +      {
> +        fingerprint = "42B9 5F7C 4FC2 CA13 FD4E  86B6 F0D8 B7CE 0B7E C148";
> +      }
> +    ];
> +  };

You added this correctly in the first commit, well done. But your commit message still contains a note of "refactor". Please remove that from the body, because there is no refactor happening at all here (in both commit messages).
