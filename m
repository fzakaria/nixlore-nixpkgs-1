From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.decora-wifi: init at 1.4
Date: Sun, 30 Mar 2025 09:44:30 +0000
Message-ID: <394560.rc2020111209@nixpkgs.nixlore.dev>
In-Reply-To: <394560.patch.d56c66433cfb@nixpkgs.nixlore.dev>
References: <394560@nixpkgs.nixlore.dev> <394560.patch.d56c66433cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394560#discussion_r2020111209
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3271,6 +3271,8 @@ self: super: with self; {
>  
>    decopatch = callPackage ../development/python-modules/decopatch { };
>  
> +  decora-wifi = callPackage ../development/python-modules/decora-wifi { };

Path has a dash here, but the actual files you've added have an underscore.
