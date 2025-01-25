From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Sat, 25 Jan 2025 01:50:53 +0000
Message-ID: <360310.rc1929433398@nixpkgs.nixlore.dev>
In-Reply-To: <360310.rc1875902711@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev> <360310.rc1875902711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1929433398
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqodeng/default.nix b/pkgs/development/python-modules/pyqodeng/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    qtpy
> +    pyside6
> +  ];
> +
> +  pythonImportsCheck = [ "pyqodeng" ];
> +
> +  meta = {
> +    description = "Angr's fork of pyQode.core, used as part of angr management";

I'm not sure what you're thinking of.
