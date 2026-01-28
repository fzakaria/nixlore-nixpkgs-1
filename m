From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Camshark
Date: Wed, 28 Jan 2026 16:38:43 +0000
Message-ID: <408455.rc2737516875@nixpkgs.nixlore.dev>
In-Reply-To: <408455.patch.75cf1ea81a96@nixpkgs.nixlore.dev>
References: <408455@nixpkgs.nixlore.dev> <408455.patch.75cf1ea81a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408455#discussion_r2737516875
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pixutils/default.nix b/pkgs/development/python-modules/pixutils/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Python image processing and pixel utilities";
> +    homepage = "https://github.com/tomba/pixutils";
> +    license = licenses.lgpl3;
> +    maintainers = with maintainers; [ phodina ];
> +    platforms = platforms.unix;
> +  };

```suggestion
  meta = {
    description = "Python image processing and pixel utilities";
    homepage = "https://github.com/tomba/pixutils";
    license = lib.licenses.lgpl3Only;
    maintainers = with lib.maintainers; [ phodina ];
    platforms = lib.platforms.unix;
  };
```
