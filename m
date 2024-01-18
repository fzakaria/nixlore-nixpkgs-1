From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.mitmproxy: fix build, minor cleanups
Date: Thu, 18 Jan 2024 12:12:09 +0000
Message-ID: <281297.rc1457355162@nixpkgs.nixlore.dev>
In-Reply-To: <281297.rc1456533107@nixpkgs.nixlore.dev>
References: <281297@nixpkgs.nixlore.dev> <281297.rc1456533107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281297#discussion_r1457355162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -136,6 +137,6 @@ buildPythonPackage rec {
>      homepage = "https://mitmproxy.org/";
>      changelog = "https://github.com/mitmproxy/mitmproxy/blob/${version}/CHANGELOG.md";
>      license = licenses.mit;

I think the general consensus is not to the set fromSource explicitly. Please create an extra PR for that, i don't want to add it here
