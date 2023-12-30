From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: avoid re-adding unsupported kernel branches (4.14) in this case in updater scripts
Date: Sat, 30 Dec 2023 14:12:00 +0000
Message-ID: <277708.rc1438610750@nixpkgs.nixlore.dev>
In-Reply-To: <277708.rc1438596853@nixpkgs.nixlore.dev>
References: <277708@nixpkgs.nixlore.dev> <277708.rc1438596853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277708#discussion_r1438610750
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/min-kernel-branch.txt b/pkgs/os-specific/linux/kernel/min-kernel-branch.txt
> @@ -0,0 +1 @@
> +4.19

That's a good point, updated accordingly! :)
