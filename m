From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codexctl: init at 1701639955
Date: Thu, 14 Dec 2023 09:23:46 +0000
Message-ID: <273996.rc1426453700@nixpkgs.nixlore.dev>
In-Reply-To: <273996.patch.b0d3adea4f51@nixpkgs.nixlore.dev>
References: <273996@nixpkgs.nixlore.dev> <273996.patch.b0d3adea4f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273996#discussion_r1426453700
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/codexctl/default.nix b/pkgs/applications/misc/remarkable/codexctl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [ paramiko psutil requests loguru protobuf six ];
> +
> +  meta = with lib; {
> +    description = "A tool to modify remarkable device versions";
> +    homepage = "https://github.com/jayy001/codexctl";
> +    license = licenses.gpl3;
> +    maintainers = [ ];

You need to add yourself as a maintainer
