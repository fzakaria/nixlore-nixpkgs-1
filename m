From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `qemu-utils`: reduce build closure size
Date: Sun, 29 Oct 2023 10:51:46 +0000
Message-ID: <262579.c1784064387@nixpkgs.nixlore.dev>
In-Reply-To: <262579@nixpkgs.nixlore.dev>
References: <262579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262579#issuecomment-1784064387
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the configuration flags don't affect the utils too much, that should work.
Even if some flags need to be propagated, the qemu-utils derivation might still converge to like two variations or something.
