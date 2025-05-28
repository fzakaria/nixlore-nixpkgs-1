From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Wed, 28 May 2025 05:04:15 +0000
Message-ID: <411635.rc2110919887@nixpkgs.nixlore.dev>
In-Reply-To: <411635.patch.01971a632323@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.patch.01971a632323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2110919887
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

I've included MIT here since the bulk of Sharkey is AGPL3-licensed, but contains some MIT-licensed code according to https://activitypub.software/TransFem-org/Sharkey/-/blob/develop/COPYING. Is this correct?
