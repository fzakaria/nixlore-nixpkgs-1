From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onthespot: 0.5 -> 1.0.4
Date: Tue, 19 Nov 2024 13:08:53 +0000
Message-ID: <356878.rc1848331322@nixpkgs.nixlore.dev>
In-Reply-To: <356878.patch.88a215d87c65@nixpkgs.nixlore.dev>
References: <356878@nixpkgs.nixlore.dev> <356878.patch.88a215d87c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356878#discussion_r1848331322
X-GitHub-Login: onny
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

Is `setuptools` still required in the buildInputs after it was added to `build-system`?
