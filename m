From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udisks2: Fix CVE-2025-6019
Date: Mon, 23 Jun 2025 11:33:01 +0000
Message-ID: <417763.c2996120105@nixpkgs.nixlore.dev>
In-Reply-To: <417763@nixpkgs.nixlore.dev>
References: <417763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417763#issuecomment-2996120105
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ehm... This is just a drive-by comment, I am sorry that I cannot offer more time right now, but:

Is the [provided patch](https://www.openwall.com/lists/oss-security/2025/06/17/5/2) exhaustive? It seems to me that the patch intends to add the nosuid and nodev mount options in case of "Linux filesystems", but isn't it missing some other such filesystems auch as btrfs and others?

(Independently of this remark, it is great that we as a community were able to update nixpkgs so quickly -- thanks to those of you who made this possible!)
