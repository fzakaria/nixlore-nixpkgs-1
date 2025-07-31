From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deskthing: init at 0.11.17
Date: Thu, 31 Jul 2025 05:58:09 +0000
Message-ID: <406532.rc2244422062@nixpkgs.nixlore.dev>
In-Reply-To: <406532.patch.acc76d9fc195@nixpkgs.nixlore.dev>
References: <406532@nixpkgs.nixlore.dev> <406532.patch.acc76d9fc195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406532#discussion_r2244422062
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskthing/package.nix b/pkgs/by-name/de/deskthing/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  extraPkgs =
> +    pkgs: with pkgs; [
> +      vips
> +    ];
> +
> +  meta = {
> +    homepage = "https://deskthing.app/";
> +    downloadPage = "https://github.com/ItsRiprod/${pname}/releases/";

```suggestion
    downloadPage = "https://github.com/ItsRiprod/deskthing/releases/";
```
