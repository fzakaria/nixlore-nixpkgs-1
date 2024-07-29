From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Linux 6.11-rc1 (and misc fixes)
Date: Mon, 29 Jul 2024 15:33:09 +0000
Message-ID: <330862.rc1695443782@nixpkgs.nixlore.dev>
In-Reply-To: <330862.rc1695442180@nixpkgs.nixlore.dev>
References: <330862@nixpkgs.nixlore.dev> <330862.rc1695442180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330862#discussion_r1695443782
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update-mainline.py b/pkgs/os-specific/linux/kernel/update-mainline.py
> @@ -98,6 +98,15 @@ def commit(message):
>      return subprocess.check_call(["git", "commit", "-m", message, VERSIONS_FILE])
>  
>  
> +def to_nixpkgs_version(version: Version) -> str:

Well it is the exact spelling used in nixpkgs
