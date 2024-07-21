From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mricron: init at 1.0.20190902
Date: Sun, 21 Jul 2024 19:34:17 +0000
Message-ID: <301030.rc1685799954@nixpkgs.nixlore.dev>
In-Reply-To: <301030.patch.d0f0a642eb84@nixpkgs.nixlore.dev>
References: <301030@nixpkgs.nixlore.dev> <301030.patch.d0f0a642eb84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301030#discussion_r1685799954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mricron/package.nix b/pkgs/by-name/mr/mricron/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  desktopItems = [
> +    (makeDesktopItem {
> +      type = "Application";
> +      name = "mricron";
> +      desktopName = "MRIcron";
> +      comment = "A application to display NIfTI medical imaging data.";
> +      exec = "mricron %U";
> +      icon = "${pname}";

```suggestion
      icon = "mricron";
```
