From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy2: add `package` option
Date: Fri, 06 Jun 2025 11:14:02 +0000
Message-ID: <411451.rc2132007750@nixpkgs.nixlore.dev>
In-Reply-To: <411451.patch.101965187eb1@nixpkgs.nixlore.dev>
References: <411451@nixpkgs.nixlore.dev> <411451.patch.101965187eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411451#discussion_r2132007750
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -28,5 +28,7 @@
>  
>  - `services.clamsmtp` is unmaintained and was removed from Nixpkgs.
>  
> +- `services.dnscrypt-proxy2` gains a `package` option to specify dnscrypt-proxy package to use.

Maybe make `package` clickable?
