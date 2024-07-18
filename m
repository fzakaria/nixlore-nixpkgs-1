From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Thu, 18 Jul 2024 08:14:50 +0000
Message-ID: <327902.rc1682410400@nixpkgs.nixlore.dev>
In-Reply-To: <327902.patch.33bcb49957ec@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev> <327902.patch.33bcb49957ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#discussion_r1682410400
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mingtest/package.nix b/pkgs/by-name/mi/mingtest/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +     sed -i -e 's$include(CDeploy)$$' CMakeLists.txt
> +     sed -i -e 's$install_deploy_export()$$' CMakeLists.txt
> +  '';
> +
> +  buildPhase =''
> +  '';
> +
> +  buildInputs = [ cmake texliveFull ];

Are you serious about that?
Did you know texliveFull has a 4+G size?
