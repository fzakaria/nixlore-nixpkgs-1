From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/siyuan: init module
Date: Sun, 30 Jun 2024 16:06:21 +0000
Message-ID: <323617.c2198608245@nixpkgs.nixlore.dev>
In-Reply-To: <323617@nixpkgs.nixlore.dev>
References: <323617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323617#issuecomment-2198608245
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for creating this PR.

It looks like you also noticed that I forgot the `ldflags` and `tags` from the go package, thanks for adding those. (Those may be better to put in a separate commit though...)

I probably can't help much with the internals of the package, since I don't really know Go, but I can try.
