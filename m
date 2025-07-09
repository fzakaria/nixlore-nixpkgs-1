From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_clickhouse:_25.3.5.42_=E2=86=92_25.7.4.11?=
Date: Wed, 09 Jul 2025 18:30:36 +0000
Message-ID: <423835.rc2195719480@nixpkgs.nixlore.dev>
In-Reply-To: <423835.patch.d5228f9ede8b@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev> <423835.patch.d5228f9ede8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835#discussion_r2195719480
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

I think we should rename another package to `clickhouse-lts`, and either name the new one `clickhouse` (but current users will get updated to latest stable this way), or `clickhouse-stable` (so they will have to make a decision on next update).

Need a maintainer opinion here :slightly_smiling_face:
