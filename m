From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebcopy: init at 7.0.2
Date: Tue, 30 Jul 2024 21:15:21 +0000
Message-ID: <331157.rc1697604779@nixpkgs.nixlore.dev>
In-Reply-To: <331157@nixpkgs.nixlore.dev>
References: <331157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331157#discussion_r1697604779
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pywebcopy/package.nix b/pkgs/by-name/py/pywebcopy/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postPatch = ''
> +    touch requirements.txt
> +  '';
> +
> +  nativeBuildInputs = with python3Packages; [ setuptools ];
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
```
