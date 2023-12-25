From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Mon, 25 Dec 2023 08:23:45 +0000
Message-ID: <276662.rc1436011610@nixpkgs.nixlore.dev>
In-Reply-To: <276662.patch.1813aaf111ab@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.patch.1813aaf111ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1436011610
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1735,6 +1737,8 @@ self: super: with self; {
>  
>    busypie = callPackage ../development/python-modules/busypie { };
>  
> +  bytesize = toPythonModule (pkgs.libbytesize);

Is this OK?
