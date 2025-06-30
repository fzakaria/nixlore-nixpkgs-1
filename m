From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Mon, 30 Jun 2025 17:47:31 +0000
Message-ID: <411635.rc2175596886@nixpkgs.nixlore.dev>
In-Reply-To: <411635.patch.01971a632323@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.patch.01971a632323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2175596886
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +
> +    runHook postFixup
> +  '';
> +
> +  meta = with lib; {
> +    description = "🌎 A Sharkish microblogging platform 🚀";
> +    homepage = "https://joinsharkey.org";
> +    changelog = "https://activitypub.software/TransFem-org/Sharkey/-/releases";

common practice is to point to the *exact release* with string interpolation of the version.
