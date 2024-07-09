From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 09 Jul 2024 05:15:44 +0000
Message-ID: <311156.rc1669729498@nixpkgs.nixlore.dev>
In-Reply-To: <311156.rc1669585102@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.rc1669585102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1669729498
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blessings/default.nix b/pkgs/development/python-modules/blessings/default.nix
> @@ -3,33 +3,35 @@
>    buildPythonPackage,
>    fetchPypi,
>    six,
> -  nose,
> +  pynose,

Will remove pynose and disable testing for all applicable packages.
