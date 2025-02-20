From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] garmindb: init at 3.6.3
Date: Thu, 20 Feb 2025 19:24:59 +0000
Message-ID: <383553.rc1964213305@nixpkgs.nixlore.dev>
In-Reply-To: <383553.patch.8dad9dd979db@nixpkgs.nixlore.dev>
References: <383553@nixpkgs.nixlore.dev> <383553.patch.8dad9dd979db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383553#discussion_r1964213305
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fitfile/default.nix b/pkgs/development/python-modules/fitfile/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "fitfile" ];
> +
> +  meta = {
> +    description = "Python Fit file parser";
> +    license = lib.licenses.gpl2;

Same here
