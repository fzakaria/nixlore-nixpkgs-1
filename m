From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openusd: 24.08 -> 24.11
Date: Mon, 27 Jan 2025 15:08:50 +0000
Message-ID: <376119.rc1930686756@nixpkgs.nixlore.dev>
In-Reply-To: <376119.rc1929725326@nixpkgs.nixlore.dev>
References: <376119@nixpkgs.nixlore.dev> <376119.rc1929725326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376119#discussion_r1930686756
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -153,7 +151,6 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs =
>      [
> -      boost

huh, colour me surprised! can confirm that it builds for me locally after adding that back
