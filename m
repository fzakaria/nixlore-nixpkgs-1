From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ranger: 1.9.3 -> 1.9.3-unstable-2023-08-23
Date: Tue, 23 Apr 2024 13:29:50 +0000
Message-ID: <280143.rc1576268322@nixpkgs.nixlore.dev>
In-Reply-To: <280143.rc1574750831@nixpkgs.nixlore.dev>
References: <280143@nixpkgs.nixlore.dev> <280143.rc1574750831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280143#discussion_r1576268322
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -353,6 +353,9 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - New options were added to the dnsdist module to enable and configure a DNSCrypt endpoint (see `services.dnsdist.dnscrypt.enable`, etc.).
>    The module can generate the DNSCrypt provider key pair, certificates and also performs their rotation automatically with no downtime.
>  
> +- The ranger file manager was updated from the latest release (which is a few

It's less about compatibility and more about how close master is to production-quality. 100% fair though, I haven't really run into any regressions myself over a few months, so I'm fine with dropping the changelog entry.
