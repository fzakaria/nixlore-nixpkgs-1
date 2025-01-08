From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pyicloud: update list of dependencies + fix py313 build
Date: Wed, 08 Jan 2025 09:16:24 +0000
Message-ID: <372076.rc1906858656@nixpkgs.nixlore.dev>
In-Reply-To: <372076.patch.fb2d9118e5cc@nixpkgs.nixlore.dev>
References: <372076@nixpkgs.nixlore.dev> <372076.patch.fb2d9118e5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372076#discussion_r1906858656
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyicloud/default.nix b/pkgs/development/python-modules/pyicloud/default.nix
> @@ -34,12 +31,9 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [

https://github.com/picklepete/pyicloud/blob/master/requirements.txt
