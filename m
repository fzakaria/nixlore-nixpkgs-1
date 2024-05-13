From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at 20230525.1
Date: Mon, 13 May 2024 16:25:22 +0000
Message-ID: <308431.rc1598742390@nixpkgs.nixlore.dev>
In-Reply-To: <308431.rc1598073871@nixpkgs.nixlore.dev>
References: <308431@nixpkgs.nixlore.dev> <308431.rc1598073871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308431#discussion_r1598742390
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ey/eyewitness/package.nix b/pkgs/by-name/ey/eyewitness/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    pyvirtualdisplay
> +    pylev
> +    netaddr
> +    pydevtool
> +  ] ++ [
> +    firefox-esr
> +    xvfb-run
> +    geckodriver

due to the nature of the script, selenium based projects require web browser engine i.e Gecko in this situation the program collects content like HTML, XML, images and GeckoDriver is a connecting link to the Firefox browser for Selenium based projects. It is a proxy that helps you communicate with Gecko-based browsers.
