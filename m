From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: Allow UsePAM being null
Date: Fri, 05 Dec 2025 11:46:00 +0000
Message-ID: <417055.c3616559714@nixpkgs.nixlore.dev>
In-Reply-To: <417055@nixpkgs.nixlore.dev>
References: <417055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417055#issuecomment-3616559714
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the initrd has some OpenSSH integration. I suspect this PR is unrelated, but I'll check.

I checked. sshd's UsePAM option won't influence the initrd SSH. The initrd SSH has "UsePAM no" hard-coded.
