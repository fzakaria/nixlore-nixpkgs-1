From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: Doesn't take into account repo files checked out elsewhere than besides the `.git` (read bare) folder
Date: Sun, 06 Jul 2025 15:56:08 +0000
Message-ID: <422940.c3042078165@nixpkgs.nixlore.dev>
In-Reply-To: <422940@nixpkgs.nixlore.dev>
References: <422940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422940#issuecomment-3042078165
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first question is if this case is supported on legacy nixos-rebuild or not. If yes, this is a regression that needs to be fixed, but if no this is a feature request.

But since this touches the part of the resolution of Flake directories, let me ping @Mic92 since he is the one that wrote this code.
