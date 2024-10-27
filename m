From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-poppler: init at 0.4.1
Date: Sun, 27 Oct 2024 11:54:17 +0000
Message-ID: <351620.rc1818072052@nixpkgs.nixlore.dev>
In-Reply-To: <351620.patch.aa8854e169ac@nixpkgs.nixlore.dev>
References: <351620@nixpkgs.nixlore.dev> <351620.patch.aa8854e169ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351620#discussion_r1818072052
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-poppler/default.nix b/pkgs/development/python-modules/python-poppler/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  pythonImportCheck = [ "poppler" ];
> +
> +  meta = {
> +    description = "Python binding to poppler-cpp";
> +    homepage = "https://github.com/cbrunet/python-poppler";
> +    changelog = "https://cbrunet.net/python-poppler/changelog.html";
> +    license = lib.licenses.gpl2Only;

According to the file headers (e.g., https://github.com/cbrunet/python-poppler/blob/master/src/poppler/__init__.py) it looks like `GPLv2+`.

```suggestion
    license = lib.licenses.gpl2Plus;
```
