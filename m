From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Linux 6.11-rc1 (and misc fixes)
Date: Tue, 30 Jul 2024 08:23:13 +0000
Message-ID: <330862.rc1696542207@nixpkgs.nixlore.dev>
In-Reply-To: <330862.rc1695455826@nixpkgs.nixlore.dev>
References: <330862@nixpkgs.nixlore.dev> <330862.rc1695455826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330862#discussion_r1696542207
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

Rewrote that bit a bunch more
