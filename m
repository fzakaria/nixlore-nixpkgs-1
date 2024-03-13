From: "Laurent2916" <Laurent2916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hash mismatch for github.copilot-chat vscode extension
Date: Wed, 13 Mar 2024 17:18:32 +0000
Message-ID: <295641.c1995058206@nixpkgs.nixlore.dev>
In-Reply-To: <295641@nixpkgs.nixlore.dev>
References: <295641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295641#issuecomment-1995058206
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

damn sorry about that, I reviewed https://github.com/NixOS/nixpkgs/pull/294690 too quickly, didn't saw the hash hadn't been updated. Also I looked at my shell history, I did try to build it, though with the wrong nixpkgs revision :sweat: (I ran `NIXPKGS_ALLOW_UNFREE=1 nix build -L NixOS/nixpkgs#vscode-extensions.github.copilot-chat --impure` instead of `NIXPKGS_ALLOW_UNFREE=1 nix build -L github:NixOS/nixpkgs#vscode-extensions.github.copilot-chat --impure`). I should have just use `nixpkgs-review`. I'll submit a fix!
