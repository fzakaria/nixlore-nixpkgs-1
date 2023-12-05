From: "Delta456" <Delta456@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: 2023.44 -> 2023.48
Date: Tue, 05 Dec 2023 13:06:46 +0000
Message-ID: <270941.rc1415580637@nixpkgs.nixlore.dev>
In-Reply-To: <270941.rc1415570790@nixpkgs.nixlore.dev>
References: <270941@nixpkgs.nixlore.dev> <270941.rc1415570790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270941#discussion_r1415580637
X-GitHub-Login: Delta456
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -104,7 +104,7 @@ stdenv.mkDerivation {
>  
>    # Return vcreate_test.v and vtest.v, so the user can use it.
>    postInstall = ''
> -    cp $HOME/vcreate_test.v $out/lib/cmd/tools/vcreate_test.v
> +    cp $HOME/vcreate_init_test.v $out/lib/cmd/tools/vcreate_init_test.v

Fair
