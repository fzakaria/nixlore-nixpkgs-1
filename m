From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordpass: init at 5.19.3
Date: Thu, 18 Apr 2024 16:05:24 +0000
Message-ID: <304807.rc1571029804@nixpkgs.nixlore.dev>
In-Reply-To: <304807.patch.1765ef023b4f@nixpkgs.nixlore.dev>
References: <304807@nixpkgs.nixlore.dev> <304807.patch.1765ef023b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304807#discussion_r1571029804
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +, at-spi2-atk, at-spi2-core, libdrm, mesa, libxkbcommon
> +, harfbuzz, libsecret, buildFHSEnv
> +}:
> +
> +let
> +  version = "5.14.23";
> +
> +  deps = pkgs: [

```suggestion
  deps = [
```
