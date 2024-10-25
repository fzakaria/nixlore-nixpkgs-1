From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worldpainter: init at 2.23.2
Date: Fri, 25 Oct 2024 07:20:46 +0000
Message-ID: <323644.rc1816134170@nixpkgs.nixlore.dev>
In-Reply-To: <323644.patch.e14a65219276@nixpkgs.nixlore.dev>
References: <323644@nixpkgs.nixlore.dev> <323644.patch.e14a65219276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323644#discussion_r1816134170
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worldpainter/package.nix b/pkgs/by-name/wo/worldpainter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https:/www.worldpainter.net/";
> +    description = "WorldPainter is an interactive map generator for Minecraft. It allows you to \"paint\" landscapes using similar tools as a regular paint program. Sculpt and mould the terrain, paint materials, trees, snow and ice, etc. onto it, and much more";
> +    license = with lib.licenses; [ gpl3 ];
> +    maintainers = with lib.maintainers; [ eymeric ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
```
