From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-poppler: init at 0.4.1
Date: Mon, 28 Oct 2024 09:37:22 +0000
Message-ID: <351620.rc1818716107@nixpkgs.nixlore.dev>
In-Reply-To: <351620.rc1818072052@nixpkgs.nixlore.dev>
References: <351620@nixpkgs.nixlore.dev> <351620.rc1818072052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351620#discussion_r1818716107
X-GitHub-Login: onny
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

Thank you, fixed it!
