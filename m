From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs-progs: (chattr) Failure to create swapfile in fs with compression off in subvolume
Date: Fri, 21 Feb 2025 21:49:52 +0000
Message-ID: <384047.c2675618313@nixpkgs.nixlore.dev>
In-Reply-To: <384047@nixpkgs.nixlore.dev>
References: <384047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384047#issuecomment-2675618313
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be caused by setting `compression none` instead of `compression ""`
