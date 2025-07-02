From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] homebox: 0.19.0 -> 0.20.2
Date: Wed, 02 Jul 2025 10:38:47 +0000
Message-ID: <421105.rc2179723549@nixpkgs.nixlore.dev>
In-Reply-To: <421105.patch.2e16d7034a6d@nixpkgs.nixlore.dev>
References: <421105@nixpkgs.nixlore.dev> <421105.patch.2e16d7034a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421105#discussion_r2179723549
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -47,6 +47,8 @@
>  
>  - The systemd initrd will now respect `x-systemd.wants` and `x-systemd.requires` for reliably unlocking multi-disk bcachefs volumes.
>  
> +- `homebox` 0.20.0 changed how assets are stored and hashed. It is recommended to back up your database before this update.

Maybe add a link here to the upstream warning so people can see exactly, why the warning is warranted.
