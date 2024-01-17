From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.mitmproxy: fix build, minor cleanups
Date: Wed, 17 Jan 2024 21:58:50 +0000
Message-ID: <281297.rc1456533107@nixpkgs.nixlore.dev>
In-Reply-To: <281297.patch.1858cedf44e2@nixpkgs.nixlore.dev>
References: <281297@nixpkgs.nixlore.dev> <281297.patch.1858cedf44e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281297#discussion_r1456533107
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -136,6 +137,6 @@ buildPythonPackage rec {
>      homepage = "https://mitmproxy.org/";
>      changelog = "https://github.com/mitmproxy/mitmproxy/blob/${version}/CHANGELOG.md";
>      license = licenses.mit;

Could you add sourceProvenance please ?
