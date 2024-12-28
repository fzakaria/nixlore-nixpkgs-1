From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add aarch64-darwin/x68_64-darwin support.
Date: Sat, 28 Dec 2024 19:12:07 +0000
Message-ID: <368638.rc1898974964@nixpkgs.nixlore.dev>
In-Reply-To: <368638.patch.735c4af1818c@nixpkgs.nixlore.dev>
References: <368638@nixpkgs.nixlore.dev> <368638.patch.735c4af1818c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368638#discussion_r1898974964
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -21,202 +23,237 @@
> [...]
>    meta = {
> -    changelog = "https://github.com/bitwarden/clients/releases/tag/${src.rev}";
> -    inherit description;
> +    changelog = "https://github.com/bitwarden/clients/releases/tag/desktop-v${version}";
> +    description = "Secure and free password manager for all of your devices";
>      homepage = "https://bitwarden.com";
>      license = lib.licenses.gpl3;
>      maintainers = with lib.maintainers; [ amarshall ];

I don’t have much interest in maintaining a non-source build, so maintainers will have to be different for non-source build.

Also please squash commits that only revert changes within the PR.
