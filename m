From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyqt5-multimedia: rename from pyqt5_with_qtmultimedia
Date: Sun, 14 Jan 2024 20:54:03 +0000
Message-ID: <279394.rc1451801539@nixpkgs.nixlore.dev>
In-Reply-To: <279394.rc1451795538@nixpkgs.nixlore.dev>
References: <279394@nixpkgs.nixlore.dev> <279394.rc1451795538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279394#discussion_r1451801539
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11013,7 +11013,7 @@ self: super: with self; {
>  
>    pyqt5-sip = callPackage ../development/python-modules/pyqt/sip.nix { };
>  
> -  pyqt5_with_qtmultimedia = self.pyqt5.override {
> +  pyqt5-multimedia = self.pyqt5.override {

yes we can decide how to name this one. I am not a fan to include `with`/`without`/... in names.
