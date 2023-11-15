From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restic doesn't break stale locks
Date: Wed, 15 Nov 2023 22:26:12 +0000
Message-ID: <267690.c1813360331@nixpkgs.nixlore.dev>
In-Reply-To: <267690@nixpkgs.nixlore.dev>
References: <267690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267690#issuecomment-1813360331
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(As a workaround in the meantime you might wish to use `backupPrepareCommand` to run `restic-$YOURBACKUP unlock` in the way you described.)
