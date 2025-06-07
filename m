From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Sat, 07 Jun 2025 10:35:24 +0000
Message-ID: <411635.rc2133725346@nixpkgs.nixlore.dev>
In-Reply-To: <411635.rc2110919887@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.rc2110919887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2133725346
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "🌎 A Sharkish microblogging platform 🚀";
> +    homepage = "https://joinsharkey.org";
> +    changelog = "https://activitypub.software/TransFem-org/Sharkey/-/releases";
> +    license = with licenses; [
> +      agpl3Only
> +      mit

The MIT licensed code seems to be only in dependencies. Following [the license meta documentation](https://nixos.org/manual/nixpkgs/stable/#var-meta-license), I would assume, that multiple licenses are only needed if the package itself is dual licensed (i.e., `AGPL-3.0-or-later AND MIT`). But having the MIT here is probably not bad either, because the dependencies could be interpreted as part of the package.
