From: "lk108" <lk108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Fri, 08 Mar 2024 14:04:15 +0000
Message-ID: <289642.rc1517758168@nixpkgs.nixlore.dev>
In-Reply-To: <289642.rc1517721302@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.rc1517721302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1517758168
X-GitHub-Login: lk108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  buildInputs = [
> +    qt5.qtbase
> +    qt5.qtwebengine
> +    qt5.qtquickcontrols2
> +    lomiri.lomiri-ui-toolkit
> +    lomiri.lomiri-ui-extras
> +    lomiri.lomiri-api
> +    lomiri.lomiri-indicator-network # Lomiri.Connectivity module

Yes. I had not informed link2xt about this because I did not have time before to test whether it runs from main. I just checked, it does.
