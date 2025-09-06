From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: source /etc/profile to account for changed PATH
Date: Sat, 06 Sep 2025 21:52:35 +0000
Message-ID: <365403.c3263241612@nixpkgs.nixlore.dev>
In-Reply-To: <365403@nixpkgs.nixlore.dev>
References: <365403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365403#issuecomment-3263241612
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Since you reviewed #355269, could you please have a look at this one as well. It fixes `nixos-install` installing the bootloader when it's installing into a chroot.
