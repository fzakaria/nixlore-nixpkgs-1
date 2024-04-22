From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ranger: 1.9.3 -> 1.9.3-unstable-2023-08-23
Date: Mon, 22 Apr 2024 13:22:01 +0000
Message-ID: <280143.rc1574750831@nixpkgs.nixlore.dev>
In-Reply-To: <280143.patch.5120d3d03bfe@nixpkgs.nixlore.dev>
References: <280143@nixpkgs.nixlore.dev> <280143.patch.5120d3d03bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280143#discussion_r1574750831
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -353,6 +353,9 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - New options were added to the dnsdist module to enable and configure a DNSCrypt endpoint (see `services.dnsdist.dnscrypt.enable`, etc.).
>    The module can generate the DNSCrypt provider key pair, certificates and also performs their rotation automatically with no downtime.
>  
> +- The ranger file manager was updated from the latest release (which is a few

Should we even add a changelog for this? Package bumps without consequences to config or state files don't seem worth mentioning. What's the official policy on this?
