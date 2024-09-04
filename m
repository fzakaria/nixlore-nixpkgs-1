From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initrd: use the new tmpfiles options to create tmpfiles config
Date: Wed, 04 Sep 2024 10:20:20 +0000
Message-ID: <339503.c2328480262@nixpkgs.nixlore.dev>
In-Reply-To: <339503@nixpkgs.nixlore.dev>
References: <339503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339503#issuecomment-2328480262
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a second commit to emit a warning for this situation, as it took me some time to understand what was actually going wrong.
The error message from make-initrd-ng was a bit confusing since it prints a path that's different from the other log messages.
