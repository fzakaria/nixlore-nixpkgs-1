From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restic doesn't break stale locks
Date: Mon, 06 Oct 2025 13:45:13 +0000
Message-ID: <267690.c3371746038@nixpkgs.nixlore.dev>
In-Reply-To: <267690@nixpkgs.nixlore.dev>
References: <267690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267690#issuecomment-3371746038
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other restic processs are no problem because in NixOS restic is run in dedicated systemd services.

Unless you run it manually at the same time. Or unless you have two backups going to the same repo, thus two services.

E: Or unless there's a different host backing up to the same repo.
