From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] element-{web,desktop}: 1.11.91 -> 1.11.95
Date: Wed, 05 Mar 2025 18:24:08 +0000
Message-ID: <381196.rc1981940583@nixpkgs.nixlore.dev>
In-Reply-To: <381196.rc1980583320@nixpkgs.nixlore.dev>
References: <381196@nixpkgs.nixlore.dev> <381196.rc1980583320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381196#discussion_r1981940583
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -42,29 +42,34 @@ stdenv.mkDerivation (
> [...]
>      nativeBuildInputs = [
>        yarn
> -      fixup-yarn-lock
>        nodejs
> +      typescript
>        makeWrapper
>        jq
> +      nodePackages_latest.prettier

Linter successfully removed, see comment below about this potentially making updates a bit harder/annoying if upstream ever changes their i18n building
