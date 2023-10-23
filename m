From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hardened kernel updates for 2023-10-22
Date: Mon, 23 Oct 2023 00:58:20 +0000
Message-ID: <262830.rc1368027715@nixpkgs.nixlore.dev>
In-Reply-To: <262830.patch.6f82462f39a6@nixpkgs.nixlore.dev>
References: <262830@nixpkgs.nixlore.dev> <262830.patch.6f82462f39a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262830#discussion_r1368027715
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
> @@ -59,6 +59,16 @@
> [...]
> +            "extra": "-hardened1",
> +            "name": "linux-hardened-6.4.16-hardened1.patch",
> +            "sha256": "10lydnnhhq9ynng1gfaqh1mncsb0dmr27zzcbygs1xigy2bl70n9",
> +            "url": "https://github.com/anthraxx/linux-hardened/releases/download/6.4.16-hardened1/linux-hardened-6.4.16-hardened1.patch"
> +        },
> +        "sha256": "0zgj1z97jyx7wf12zrnlcp0mj4cl43ais9qsy6dh1jwylf2fq9ln",
> +        "version": "6.4.16"
> +    },

Need to drop this commit
