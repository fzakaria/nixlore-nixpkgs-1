From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onthespot: 0.5 -> 1.0.4
Date: Wed, 20 Nov 2024 01:55:35 +0000
Message-ID: <356878.rc1849393298@nixpkgs.nixlore.dev>
In-Reply-To: <356878.rc1848331322@nixpkgs.nixlore.dev>
References: <356878@nixpkgs.nixlore.dev> <356878.rc1848331322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356878#discussion_r1849393298
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onthespot/package.nix b/pkgs/by-name/on/onthespot/package.nix
> @@ -45,9 +49,11 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -    pyqt5-sip
> +    pyperclip
> +    pyqt6
> +    pyqt6-sip
>      pyxdg
> +    qt6.qtbase
>      requests
>      setuptools

No, I'll remove it from buildInputs
