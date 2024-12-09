From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pbr: fix python 3.12 compatibility; python312Packages.openstackdocstheme: allow for python 3.12; openstack for python 3.12
Date: Mon, 09 Dec 2024 18:56:34 +0000
Message-ID: <362467.rc1876514056@nixpkgs.nixlore.dev>
In-Reply-To: <362467.rc1876498089@nixpkgs.nixlore.dev>
References: <362467@nixpkgs.nixlore.dev> <362467.rc1876498089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362467#discussion_r1876514056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reno/default.nix b/pkgs/development/python-modules/reno/default.nix
> @@ -79,6 +85,6 @@ python3Packages.buildPythonApplication rec {
>      mainProgram = "reno";
>      homepage = "https://docs.openstack.org/reno/latest";
>      license = licenses.asl20;
> -    maintainers = teams.openstack.members ++ (with maintainers; [ drewrisinger guillaumekoenig ]);

Should have made it more explicit, yes. They didn't update the package in 4 years https://github.com/openstack/reno/tags and now it got absorbed into the general Openstack maintenance team https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/tools/reno
