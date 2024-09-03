From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-editor-gui: init at 0.6.1
Date: Tue, 03 Sep 2024 17:35:41 +0000
Message-ID: <337931.rc1742436887@nixpkgs.nixlore.dev>
In-Reply-To: <337931.patch.110d71aa9837@nixpkgs.nixlore.dev>
References: <337931@nixpkgs.nixlore.dev> <337931.patch.110d71aa9837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337931#discussion_r1742436887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      exec = pname;
> +      desktopName = "Sieve Editor";
> +      icon = pname;

```suggestion
      name = "sieve-editor-gui";
      exec = "sieve-editor-gui";
      desktopName = "Sieve Editor";
      icon = "sieve-editor-gui";
```
