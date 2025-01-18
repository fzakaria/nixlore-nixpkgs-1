From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uchmviewer: init at 8.4
Date: Sat, 18 Jan 2025 01:27:47 +0000
Message-ID: <372943.c2599451835@nixpkgs.nixlore.dev>
In-Reply-To: <372943@nixpkgs.nixlore.dev>
References: <372943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372943#issuecomment-2599451835
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Thanks for the review, please check the new push.

I've used `nix-update-script` instead of `gitUpdater`, and I think `versionCheckHook` won't work here, the programs does not have a `--version` arg, see above comment.
