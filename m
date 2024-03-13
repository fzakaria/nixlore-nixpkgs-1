From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/binfmt: fix race condition between systemd-tmpfiles and systemd-binfmt
Date: Wed, 13 Mar 2024 12:53:34 +0000
Message-ID: <295370.r1934099157@nixpkgs.nixlore.dev>
In-Reply-To: <295370@nixpkgs.nixlore.dev>
References: <295370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295370#pullrequestreview-1934099157
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is something we should probably upstream. Seems like a general use case to let tmpfiles setup files for binfmt.

Reviewed-by: nikstur <nikstur@users.noreply.github.com>
