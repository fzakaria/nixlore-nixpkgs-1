From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: assert when `label` and `device` are set simultaneously
Date: Sun, 08 Dec 2024 23:46:42 +0000
Message-ID: <362481.c2526503101@nixpkgs.nixlore.dev>
In-Reply-To: <362481@nixpkgs.nixlore.dev>
References: <362481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362481#issuecomment-2526503101
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danielbarter It doesn't make sense to me that setting the `label` before #361418 would have worked any different. With and without that PR, it should result in a line in `/etc/fstab` with a bogus `/dev/disk/by-label/root` device field.
