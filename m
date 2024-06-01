From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hickory-dns: rename from trust-dns
Date: Sat, 01 Jun 2024 17:35:37 +0000
Message-ID: <316466.rc1623255569@nixpkgs.nixlore.dev>
In-Reply-To: <316466.patch.f9df9508f4a3@nixpkgs.nixlore.dev>
References: <316466@nixpkgs.nixlore.dev> <316466.patch.f9df9508f4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316466#discussion_r1623255569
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

the release notes don't seem to handle renamed options: the nixos manual was failing to build unless i change the format to this.
