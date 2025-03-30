From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.decora-wifi: init at 1.4
Date: Sun, 30 Mar 2025 17:16:18 +0000
Message-ID: <394560.rc2020203901@nixpkgs.nixlore.dev>
In-Reply-To: <394560.patch.d56c66433cfb@nixpkgs.nixlore.dev>
References: <394560@nixpkgs.nixlore.dev> <394560.patch.d56c66433cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394560#discussion_r2020203901
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/decora-wifi/default.nix b/pkgs/development/python-modules/decora-wifi/default.nix
> @@ -6,16 +6,17 @@
> [...]
>      pname = "decora-wifi";
>      inherit version;
>      hash = "sha256-BIQssxEpwCIyj5z0N2ev9cJr/y907g0Lb7h5iD9dApM=";
>    };
>  
> -  dependencies = [ requests ];
> +  pythonImportsCheck = [ "decora-wifi" ];
> +  doCheck = false;

Please add the comment.
