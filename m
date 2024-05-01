From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fixes to packages i maintain
Date: Wed, 01 May 2024 22:04:41 +0000
Message-ID: <308047.rc1586874020@nixpkgs.nixlore.dev>
In-Reply-To: <308047.rc1586230120@nixpkgs.nixlore.dev>
References: <308047@nixpkgs.nixlore.dev> <308047.rc1586230120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308047#discussion_r1586874020
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amaranth-boards/default.nix b/pkgs/development/python-modules/amaranth-boards/default.nix
> @@ -20,8 +20,8 @@ buildPythonPackage rec {
>      hash = "sha256-dwZCKMJnEY9RjzkcJ9r3TEC7W+Wfi/P7Hjl4/d60/qo=";
>    };
>  
> -  nativeBuildInputs = [ setuptools-scm ];
> -  propagatedBuildInputs = [ setuptools amaranth ];
> +  nativeBuildInputs = [ setuptools setuptools-scm ];
> +  dependencies = [ setuptools amaranth ];

Sorry for the delay, i went AFK. I'll go ahead and merge it now, since i want to address the merge conflict that will arise in an other PR when i do so.
