From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtalarm: init at 2.5.1
Date: Fri, 06 Sep 2024 13:49:47 +0000
Message-ID: <337732.rc1747160461@nixpkgs.nixlore.dev>
In-Reply-To: <337732.patch.dc6dbca63899@nixpkgs.nixlore.dev>
References: <337732@nixpkgs.nixlore.dev> <337732.patch.dc6dbca63899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337732#discussion_r1747160461
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qt/qtalarm/package.nix b/pkgs/by-name/qt/qtalarm/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "QTalarm";
> +      exec = "qtalarm";
> +      icon = "1349069370_Alarm_Clock.png";
> +      desktopName = "QTalarm";
> +      genericName = finalAttrs.meta.description;

```suggestion
      genericName = "Nifty alarm clock";
```
