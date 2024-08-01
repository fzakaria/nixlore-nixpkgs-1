From: "illode" <illode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: add option to import extra pools during stage 1
Date: Thu, 01 Aug 2024 23:46:58 +0000
Message-ID: <330302.c2264225919@nixpkgs.nixlore.dev>
In-Reply-To: <330302@nixpkgs.nixlore.dev>
References: <330302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330302#issuecomment-2264225919
X-GitHub-Login: illode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't think it's actually related to ZFS. I suspect the module just incidentally hits the issue by hanging forever at the right time + maybe by trying to re-activate when it hung + maybe by restarting without successfully switching to a working generation. Just a guess though, I'm not familiar with what NixOS actually does when adding a new generation to the bootloader (systemd-boot, in my case).
