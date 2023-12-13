From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiwitalk: init at 0.5.1
Date: Wed, 13 Dec 2023 20:45:11 +0000
Message-ID: <269182.rc1425866205@nixpkgs.nixlore.dev>
In-Reply-To: <269182.patch.937e233218b9@nixpkgs.nixlore.dev>
References: <269182@nixpkgs.nixlore.dev> <269182.patch.937e233218b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269182#discussion_r1425866205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiwitalk/package.nix b/pkgs/by-name/ki/kiwitalk/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "KiwiTalk";
> +      exec = "kiwi-talk";
> +      icon = "kiwi-talk";
> +      desktopName = "KiwiTalk";
> +      comment = meta.description;

```suggestion
      comment = "An UNOFFICIAL cross-platform KakaoTalk client";
```
a change in meta should not trigger a rebuild
