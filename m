From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: prefer `/dev/mapper` paths for mounts
Date: Sun, 13 Jul 2025 12:24:17 +0000
Message-ID: <424814.c3067017061@nixpkgs.nixlore.dev>
In-Reply-To: <424814@nixpkgs.nixlore.dev>
References: <424814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424814#issuecomment-3067017061
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small note on the second commit: Whenever I make a clean installation of an existing config (i.e. with existing UUIDs) I manually provide said UUIDs when creating the filesystem. I know that this is trivially possible when using `mkfs.ext4`, for the tooling around partition tables it seems like the situation is more scarce (looks like only `gdisk` supports this?).

Granted, this is a rather small usecase.
