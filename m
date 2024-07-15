From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.python-ffmpeg: init at 2.0.12
Date: Mon, 15 Jul 2024 14:52:24 +0000
Message-ID: <320185.rc1677963328@nixpkgs.nixlore.dev>
In-Reply-To: <320185.patch.6e98dfa9f877@nixpkgs.nixlore.dev>
References: <320185@nixpkgs.nixlore.dev> <320185.patch.6e98dfa9f877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320185#discussion_r1677963328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ffmpeg/default.nix b/pkgs/development/python-modules/python-ffmpeg/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [ pyee ];
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +  pythonImportCheck = [ "ffmpeg" ];
> +
> +  meta = {
> +    homepage = " https://github.com/jonghwanhyeon/python-ffmpeg";
> +    description = "A python binding for FFmpeg which provides sync and async APIs";

```suggestion
    description = "Python binding for FFmpeg which provides sync and async APIs";
```
