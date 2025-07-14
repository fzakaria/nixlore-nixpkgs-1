From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvr-scan: init at 1.8.2
Date: Mon, 14 Jul 2025 21:51:22 +0000
Message-ID: <401564.rc2205890575@nixpkgs.nixlore.dev>
In-Reply-To: <401564.patch.90c987c15c1a@nixpkgs.nixlore.dev>
References: <401564@nixpkgs.nixlore.dev> <401564.patch.90c987c15c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401564#discussion_r2205890575
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dv/dvr-scan/package.nix b/pkgs/by-name/dv/dvr-scan/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    '';
> +    homepage = "http://www.dvr-scan.com";
> +    changelog = "https://github.com/Breakthrough/DVR-Scan/releases/tag/v${version}-release";
> +    mainProgram = "dvr-scan";
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ DataHearth ];
> +    platforms = lib.platforms.all;

```suggestion
```
this is default so not needed
