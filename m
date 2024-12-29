From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supergee: init at 0-unstable-2023-11-21
Date: Sun, 29 Dec 2024 08:31:19 +0000
Message-ID: <367050.rc1899086251@nixpkgs.nixlore.dev>
In-Reply-To: <367050.patch.a8fe4730e372@nixpkgs.nixlore.dev>
References: <367050@nixpkgs.nixlore.dev> <367050.patch.a8fe4730e372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367050#discussion_r1899086251
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supergee/package.nix b/pkgs/by-name/su/supergee/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/DannyGB/SuperGee";
> +    mainProgram = "SuperG";
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    license = lib.licenses.gpl3Only;
> +    description = "Vala based UI for beets";

```suggestion
    description = "Vala based UI for beets";
    homepage = "https://github.com/DannyGB/SuperGee";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
    mainProgram = "SuperG";
    maintainers = with lib.maintainers; [ bot-wxt1221 ];
```
