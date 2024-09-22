From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipet: init at 0.2.1
Date: Sun, 22 Sep 2024 14:16:43 +0000
Message-ID: <343724.rc1770564716@nixpkgs.nixlore.dev>
In-Reply-To: <343724.patch.7c408281af57@nixpkgs.nixlore.dev>
References: <343724@nixpkgs.nixlore.dev> <343724.patch.7c408281af57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343724#discussion_r1770564716
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipet/package.nix b/pkgs/by-name/pi/pipet/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +let
> +  version = "0.2.1";
> +in
> +buildGoModule rec {
> +  pname = "pipet";
> +  inherit version;

```suggestion
buildGoModule rec {
  pname = "pipet";
  version = "0.2.1";
```
