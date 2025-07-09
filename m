From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_clickhouse:_25.3.5.42_=E2=86=92_25.7.4.11?=
Date: Wed, 09 Jul 2025 20:06:08 +0000
Message-ID: <423835.rc2195880180@nixpkgs.nixlore.dev>
In-Reply-To: <423835.rc2195719480@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev> <423835.rc2195719480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835#discussion_r2195880180
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2673,6 +2673,8 @@ with pkgs;
>  
>    ckb-next = libsForQt5.callPackage ../tools/misc/ckb-next { };
>  
> +  clickhouse-stable = callPackage ../by-name/cl/clickhouse/stable.nix { };

This is perfect, thank you!
