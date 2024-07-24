From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Wed, 24 Jul 2024 06:00:14 +0000
Message-ID: <329403.rc1689182251@nixpkgs.nixlore.dev>
In-Reply-To: <329403.rc1688764282@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.rc1688764282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1689182251
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/datalad/default.nix b/pkgs/applications/version-management/datalad/default.nix
> @@ -2,13 +2,13 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "datalad";
> -  version = "1.0.2";
> +  version = "1.1.1";

yes. Without this update (as stated in the description), it fails to build (due to boto vs boto3 and python3.12)
