From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hickory-dns: rename from trust-dns
Date: Mon, 15 Jul 2024 23:05:16 +0000
Message-ID: <316466.rc1678488923@nixpkgs.nixlore.dev>
In-Reply-To: <316466.rc1623255569@nixpkgs.nixlore.dev>
References: <316466@nixpkgs.nixlore.dev> <316466.rc1623255569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316466#discussion_r1678488923
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -1017,7 +1017,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
>  
>  - [trust-dns](https://trust-dns.org/), a Rust based DNS server built to be safe
>    and secure from the ground up. Available as
> -  [services.trust-dns](#opt-services.trust-dns.enable).
> +  [services.trust-dns](options.html#opt-services.trust-dns.enable).

removed the changes to 23.11 and pushed to this PR. ofborg confirms a failure to build the manual: <https://github.com/NixOS/nixpkgs/actions/runs/9947857257/job/27481347451?pr=316466>
