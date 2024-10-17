From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.05] rsync: fix missing ipv6 support (again)
Date: Thu, 17 Oct 2024 19:30:08 +0000
Message-ID: <349349.c2420366212@nixpkgs.nixlore.dev>
In-Reply-To: <349349@nixpkgs.nixlore.dev>
References: <349349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349349#issuecomment-2420366212
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a regression: rsync-3.2.27 carried that patch already, but the patch has been removed again shortly before the 24.05 branch-off. Hence, the rsync in 24.05 only supports legacy IP.

The patch itself has already been merged in upstream rsync, but no release has been made since. https://github.com/RsyncProject/rsync/pull/558
