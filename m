From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: update homepage
Date: Tue, 02 Apr 2024 22:43:30 +0000
Message-ID: <301063.rc1548710180@nixpkgs.nixlore.dev>
In-Reply-To: <301063.rc1548707754@nixpkgs.nixlore.dev>
References: <301063@nixpkgs.nixlore.dev> <301063.rc1548707754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301063#discussion_r1548710180
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -1112,6 +1112,7 @@ in {
>            "ls -l /dev/vda* >&2",
>            "cat /proc/partitions >&2",
>            "udevadm control --stop-exec-queue",
> +          "mkdir -p /run/mdadm", # TODO why is this needed? regression in mdadm 4.3?

That was the same in 4.2. What is the correct path, in your opinion?
