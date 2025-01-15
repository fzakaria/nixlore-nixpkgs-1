From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Wed, 15 Jan 2025 21:52:26 +0000
Message-ID: <369540.rc1917382580@nixpkgs.nixlore.dev>
In-Reply-To: <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r1917382580
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satdump/package.nix b/pkgs/by-name/sa/satdump/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "A generic satellite data processing software";
> +    homepage = "https://www.satdump.org/";
> +    changelog = "https://github.com/SatDump/SatDump/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
The license contains the "or (at your option) any later version" clause
