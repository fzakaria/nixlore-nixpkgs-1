From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redumper: init at build_657
Date: Fri, 11 Apr 2025 13:39:01 +0000
Message-ID: <364796.rc2039584868@nixpkgs.nixlore.dev>
In-Reply-To: <364796.patch.cf5ef623c094@nixpkgs.nixlore.dev>
References: <364796@nixpkgs.nixlore.dev> <364796.patch.cf5ef623c094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364796#discussion_r2039584868
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/superg/redumper";
> +    description = "Low level CD dumper utility";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ hughobrien ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
    mainProgram = "redumper";
```
