From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagstamon: 3.2.1 > 3.14.0
Date: Sat, 06 Jul 2024 18:17:39 +0000
Message-ID: <324033.rc1667402763@nixpkgs.nixlore.dev>
In-Reply-To: <324033.rc1667195251@nixpkgs.nixlore.dev>
References: <324033@nixpkgs.nixlore.dev> <324033.rc1667195251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324033#discussion_r1667402763
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nagstamon/default.nix b/pkgs/tools/misc/nagstamon/default.nix
> @@ -2,26 +2,23 @@
> [...]
>  
>    # Test assumes darwin
>    doCheck = false;
>  
> -  propagatedBuildInputs = with pythonPackages; [ configparser pyqt5 psutil requests
> -     beautifulsoup4 keyring requests-kerberos kerberos lxml ];
> +  propagatedBuildInputs = with pythonPackages; [ configparser pyqt6 psutil requests
> +     beautifulsoup4 keyring requests-kerberos lxml dbus-python dateutil pysocks setuptools ];

Then you're missing an `s` at the end
