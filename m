From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.qiskit*: update qiskit and remove deprecated packages
Date: Wed, 15 Jan 2025 12:00:06 +0000
Message-ID: <357208.rc1916450269@nixpkgs.nixlore.dev>
In-Reply-To: <357208.patch.e773710f3bd7@nixpkgs.nixlore.dev>
References: <357208@nixpkgs.nixlore.dev> <357208.patch.e773710f3bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357208#discussion_r1916450269
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13444,18 +13444,12 @@ self: super: with self; {
>  
>    qiskit-finance = callPackage ../development/python-modules/qiskit-finance { };
>  
> -  qiskit-ibmq-provider = callPackage ../development/python-modules/qiskit-ibmq-provider { };
> -
> -  qiskit-ignis = callPackage ../development/python-modules/qiskit-ignis { };

You need to add entries for these in the aliases list.
