From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy: clean up and misc fixes
Date: Fri, 05 Apr 2024 20:50:23 +0000
Message-ID: <301895.rc1554284274@nixpkgs.nixlore.dev>
In-Reply-To: <301895.patch.c1b2e9f22fb4@nixpkgs.nixlore.dev>
References: <301895@nixpkgs.nixlore.dev> <301895.patch.c1b2e9f22fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301895#discussion_r1554284274
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cozy/default.nix b/pkgs/applications/audio/cozy/default.nix
> @@ -57,7 +48,6 @@ python3Packages.buildPythonApplication rec {
>  
>    propagatedBuildInputs = with python3Packages; [
>      apsw
> -    cairo
>      dbus-python

All are of these still necessary? Either the [upstream list](https://github.com/geigi/cozy/blob/027efb7622ef38795d3cc006fb0704e3a8f86ba5/meson.build#L41) is outdated or this one is.
