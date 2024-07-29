From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: refactor to use ophcrack
Date: Mon, 29 Jul 2024 07:28:02 +0000
Message-ID: <327030.rc1694730921@nixpkgs.nixlore.dev>
In-Reply-To: <327030.rc1694665132@nixpkgs.nixlore.dev>
References: <327030@nixpkgs.nixlore.dev> <327030.rc1694665132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327030#discussion_r1694730921
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
> @@ -1,73 +1 @@
> [...]
> -    license = with licenses; [ gpl2Plus ];
> -    maintainers = with maintainers; [ tochiaha ];
> -    mainProgram = "ophcrack-cli";
> -    platforms = platforms.all;
> -  };
> -}
> -
> +{ ophcrack }: ophcrack.override { enableGui = false; }

can't do because of by-name check

https://github.com/NixOS/nixpkgs/actions/runs/10139940668/job/28034153082?pr=327030
