From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitmproxy: 10.4.2 -> 11.0.0
Date: Tue, 08 Oct 2024 14:30:31 +0000
Message-ID: <347259.rc1791996392@nixpkgs.nixlore.dev>
In-Reply-To: <347259.patch.3ae8bb3e23cd@nixpkgs.nixlore.dev>
References: <347259@nixpkgs.nixlore.dev> <347259.patch.3ae8bb3e23cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347259#discussion_r1791996392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-macos/default.nix b/pkgs/development/python-modules/mitmproxy-macos/default.nix
> @@ -33,6 +30,5 @@ buildPythonPackage rec {
>      license = licenses.mit;
>      maintainers = with maintainers; [ boltzmannrain ];
>      platforms = platforms.darwin;

We should set sourceProvenenance accordingly
