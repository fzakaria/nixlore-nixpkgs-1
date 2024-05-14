From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.9.5 -> 0.10.0
Date: Tue, 14 May 2024 14:26:44 +0000
Message-ID: <311047.c2110390160@nixpkgs.nixlore.dev>
In-Reply-To: <311047@nixpkgs.nixlore.dev>
References: <311047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311047#issuecomment-2110390160
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage I looked at the nvimpager test failure with the latest neovim and it looks like they changed the default colorscheme. My tests depend on that so they fail. Sadly the name "vim" which is used for the legacy scheme in v0.10 is not available in v0.9 so I will have to hack around a bit to fix that. I might also just drop v0.9 and only support v0.10 for simplicity (but obviously only after 0.10 is released). I have to think about it and see when I find the time.

Ok, so the failure of `nvimpager` should not be a blocker to merging this PR then. You will take care of fixing it after the fact right ?
