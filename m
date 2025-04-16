From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.blacken-docs: 1.15.0 -> 1.19.1
Date: Wed, 16 Apr 2025 17:07:06 +0000
Message-ID: <399072.rc2047372158@nixpkgs.nixlore.dev>
In-Reply-To: <399072.patch.f0529548e8ad@nixpkgs.nixlore.dev>
References: <399072@nixpkgs.nixlore.dev> <399072.patch.f0529548e8ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399072#discussion_r2047372158
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blacken-docs/default.nix b/pkgs/development/python-modules/blacken-docs/default.nix
> @@ -9,34 +9,28 @@
> [...]
> +  meta = {
>      homepage = "https://github.com/adamchainz/blacken-docs";
>      changelog = "https://github.com/adamchainz/blacken-docs/blob/${src.rev}/CHANGELOG.rst";
>      description = "Run Black on Python code blocks in documentation files";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ l0b0 ];
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ l0b0 ];

Might as well inline the `with` here.
