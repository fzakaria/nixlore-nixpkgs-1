From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brush: init at 0.2.15
Date: Wed, 12 Mar 2025 03:35:05 +0000
Message-ID: <382795.c2716332097@nixpkgs.nixlore.dev>
In-Reply-To: <382795@nixpkgs.nixlore.dev>
References: <382795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382795#issuecomment-2716332097
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I didn't test the feature. Personally, I don't use the NixOS shell module. I keep original bash as my login shell, even if I use zsh/nushell/fish/brush after logging in.

And I sent a PR in https://github.com/NixOS/nixpkgs/pull/389146. Could you review it? Brush automatically loading existing bash rc files. So it might fail except adding `--norc` or `--noprofile`.
