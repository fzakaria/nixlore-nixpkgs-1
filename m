From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing AWS AMIs for nixos 23.11
Date: Mon, 11 Mar 2024 23:11:06 +0000
Message-ID: <275574.c1989616541@nixpkgs.nixlore.dev>
In-Reply-To: <275574@nixpkgs.nixlore.dev>
References: <275574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275574#issuecomment-1989616541
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dupe of: #285881
Fixed by: https://github.com/NixOS/nixpkgs/pull/292886 , which is a stop-gap to add the images to `amazon-ec2-amis.nix`. But in [this comment](https://github.com/NixOS/nixpkgs/issues/285881#issuecomment-1987311730) @arianvp points people to https://nixos.github.io/amis/ , which _does_ have 23.11 AMIs.
We can probably close this issue.
