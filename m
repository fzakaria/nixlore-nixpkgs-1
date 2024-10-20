From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninjabrain-bot: init at 1.5.1
Date: Sun, 20 Oct 2024 15:55:24 +0000
Message-ID: <342187.rc1807877607@nixpkgs.nixlore.dev>
In-Reply-To: <342187.patch.6dd1cec62bf1@nixpkgs.nixlore.dev>
References: <342187@nixpkgs.nixlore.dev> <342187.patch.6dd1cec62bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342187#discussion_r1807877607
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "ninjabrain-bot";
> +      type = "Application";
> +      exec = "ninjabrain-bot";
> +      comment = "Accurate stronghold calculator for Minecraft speedrunning.";

```suggestion
      comment = "Accurate stronghold calculator for Minecraft speedrunning";
```
