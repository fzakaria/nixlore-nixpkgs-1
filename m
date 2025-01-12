From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] services.mysqlBackup: add option to change compression algorithm
Date: Sun, 12 Jan 2025 19:01:26 +0000
Message-ID: <364630.rc1912516710@nixpkgs.nixlore.dev>
In-Reply-To: <364630.rc1907957861@nixpkgs.nixlore.dev>
References: <364630@nixpkgs.nixlore.dev> <364630.rc1907957861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364630#discussion_r1912516710
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
> @@ -140,4 +204,5 @@ in
>      };
>    };
>  
> +  meta.maintainers = [ lib.maintainers._6543 ];

@infinisil done - hope that it's the right format :)
