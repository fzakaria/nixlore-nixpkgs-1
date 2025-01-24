From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simplenote: init at version 2.22.2
Date: Fri, 24 Jan 2025 14:37:55 +0000
Message-ID: <373955.rc1928781399@nixpkgs.nixlore.dev>
In-Reply-To: <373955.patch.7cb83a9460e6@nixpkgs.nixlore.dev>
References: <373955@nixpkgs.nixlore.dev> <373955.patch.7cb83a9460e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373955#discussion_r1928781399
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  desktopItems = [
> +    makeDesktopItem
> +    {
> +      name = pname;
> +      exec = pname;
> +      icon = "simplenote";
> +      description = "The simplest way to keep notes";
> +

```suggestion
```
