From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.text_cmds,inetutils: fix build with clang 16
Date: Tue, 07 Nov 2023 16:47:32 +0000
Message-ID: <266068.c1799182771@nixpkgs.nixlore.dev>
In-Reply-To: <266068@nixpkgs.nixlore.dev>
References: <266068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266068#issuecomment-1799182771
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266068` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python311Packages.homeassistant-stubs
- python311Packages.homeassistant-stubs.dist
- qemu_xen
- qemu_xen-light
- qemu_xen_4_15
- qemu_xen_4_15-light

  4 packages failed to build:

- python310Packages.gpaw
- python310Packages.gpaw.dist
- python311Packages.gpaw
- python311Packages.gpaw.dist

  21 packages built:

- bozohttpd
- bozohttpd-minimal
- calc
- darwin.text_cmds
- dnstwist
- dnstwist.dist
- git-extras
- hub
- inetutils
- inetutils.apparmor
- jimtcl
- msfpc
- ocsinventory-agent
- ocsinventory-agent.devdoc
- openocd
- python310Packages.whois
- python310Packages.whois.dist
- python311Packages.whois
- python311Packages.whois.dist
- quilt
- tinygo
