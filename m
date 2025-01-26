From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openusd: 24.08 -> 24.11
Date: Sun, 26 Jan 2025 11:34:30 +0000
Message-ID: <376119.rc1929725326@nixpkgs.nixlore.dev>
In-Reply-To: <376119.patch.40ab1be07c27@nixpkgs.nixlore.dev>
References: <376119@nixpkgs.nixlore.dev> <376119.patch.40ab1be07c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376119#discussion_r1929725326
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -153,7 +151,6 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs =
>      [
> -      boost

this should stay in `propagatedBuildinputs`, otherwise downstream projects like blender will fail
