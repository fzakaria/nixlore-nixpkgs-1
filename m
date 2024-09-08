From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 13:46:52 +0000
Message-ID: <276662.rc1749239464@nixpkgs.nixlore.dev>
In-Reply-To: <276662.rc1749236010@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.rc1749236010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749239464
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1923,6 +1925,11 @@ self: super: with self; {
>  
>    bytecode = callPackage ../development/python-modules/bytecode { };
>  
> +  bytesize = toPythonModule (pkgs.libbytesize.override {
> +    python3 = python;

Nice, done.
