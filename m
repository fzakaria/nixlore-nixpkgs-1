From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Sat, 07 Jun 2025 11:18:41 +0000
Message-ID: <411635.rc2133762941@nixpkgs.nixlore.dev>
In-Reply-To: <411635.rc2110919887@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.rc2110919887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2133762941
X-GitHub-Login: Sorixelle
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

Yeah, i was thinking because the MIT stuff is in vendored code and not eg. NPM dependencies, it does cover the source for this package, if only in very small part. Docs aren't quite clear if that field is "licences included in source" or "licences applied to entire app" deal - since there seems to be a consensus on the "dual licencing" case, I'll drop it.
