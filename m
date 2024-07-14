From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos-rebuild: move $SSHOPTS declaration after fun definitions
Date: Sun, 14 Jul 2024 17:52:56 +0000
Message-ID: <326636.rc1677178165@nixpkgs.nixlore.dev>
In-Reply-To: <326636.r2176693825@nixpkgs.nixlore.dev>
References: <326636@nixpkgs.nixlore.dev> <326636.r2176693825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326636#discussion_r1677178165
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -332,6 +332,16 @@ nixFlakeBuild() {
>      fi
>  }
>  
> +tmpDir=$(mktemp -t -d nixos-rebuild.XXXXXX)

```suggestion
# See cleanup function below
tmpDir=$(mktemp -t -d nixos-rebuild.XXXXXX)
```
