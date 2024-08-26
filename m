From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: fix values with spaces or tabs in their name
Date: Mon, 26 Aug 2024 07:24:22 +0000
Message-ID: <336817.c2309521913@nixpkgs.nixlore.dev>
In-Reply-To: <336817@nixpkgs.nixlore.dev>
References: <336817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336817#issuecomment-2309521913
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Consider adding a test that would check if filesystem mount with space in its path mounts properly.

I might not be understanding you well. Spaces and tabs are escaped even for mount points [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems.nix#L194)
