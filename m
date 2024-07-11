From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nodriver: init at 0.34
Date: Thu, 11 Jul 2024 07:31:08 +0000
Message-ID: <326242.rc1673544079@nixpkgs.nixlore.dev>
In-Reply-To: <326242.patch.d193304f62fc@nixpkgs.nixlore.dev>
References: <326242@nixpkgs.nixlore.dev> <326242.patch.d193304f62fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326242#discussion_r1673544079
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1251,7 +1251,6 @@ self: super: with self; {
>    azure-mgmt-privatedns = callPackage ../development/python-modules/azure-mgmt-privatedns { };
>  
>    azure-mgmt-rdbms = callPackage ../development/python-modules/azure-mgmt-rdbms { };
> -

Why's this line?
