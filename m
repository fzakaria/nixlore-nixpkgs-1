From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyscraper: init at 3.14.0
Date: Wed, 15 Jan 2025 15:44:26 +0000
Message-ID: <319150.rc1916885504@nixpkgs.nixlore.dev>
In-Reply-To: <319150.patch.8e0d80f9e024@nixpkgs.nixlore.dev>
References: <319150@nixpkgs.nixlore.dev> <319150.patch.8e0d80f9e024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319150#discussion_r1916885504
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skyscraper/package.nix b/pkgs/by-name/sk/skyscraper/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  env.PREFIX = placeholder "out";
> +
> +  meta = {
> +    description = "Powerful and versatile game data scraper written in Qt and C++";
> +    homepage = "https://gemba.github.io/skyscraper/";
> +    downloadPage = "https://github.com/Gemba/skyscraper/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
Several files state (or later).
