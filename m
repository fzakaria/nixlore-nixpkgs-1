From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Wed, 28 May 2025 09:09:13 +0000
Message-ID: <411635.rc2111347047@nixpkgs.nixlore.dev>
In-Reply-To: <411635.rc2110919887@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.rc2110919887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2111347047
X-GitHub-Login: alemonmk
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

Misskey is [not dual licensed](https://github.com/NixOS/nixpkgs/blob/c0f5eabc0bfb43427b55a19e0cc75dd9b37a7112/pkgs/by-name/mi/misskey/package.nix#L131) so I don't think MIT is needed.
