From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] nixos/fwupd: mark enableTestRemote as internal
Date: Sun, 11 Feb 2024 22:13:45 +0000
Message-ID: <288133.c1937890436@nixpkgs.nixlore.dev>
In-Reply-To: <288133@nixpkgs.nixlore.dev>
References: <288133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288133#issuecomment-1937890436
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should've been backporting fwupd releases to the stable branch actually. We haven't done that at all in the past I think.

But we can merge this PR already and if we decide to backport, we'll just solve the conflict then.
