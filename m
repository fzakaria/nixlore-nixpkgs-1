From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] disko: depend on nixos-install directly
Date: Fri, 20 Sep 2024 17:02:07 +0000
Message-ID: <342320.rc1768928758@nixpkgs.nixlore.dev>
In-Reply-To: <342320.patch.4cf4459eb6ec@nixpkgs.nixlore.dev>
References: <342320@nixpkgs.nixlore.dev> <342320.patch.4cf4459eb6ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342320#discussion_r1768928758
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
> @@ -3,6 +3,8 @@
>  
>  set -e
>  
> +export PATH=@path@:$PATH

/facedesk
