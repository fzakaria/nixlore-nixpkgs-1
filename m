From: "turtton" <turtton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot-builder: fix installed_match regex
Date: Sat, 13 Jul 2024 07:39:20 +0000
Message-ID: <326695.c2226809671@nixpkgs.nixlore.dev>
In-Reply-To: <326695@nixpkgs.nixlore.dev>
References: <326695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326695#issuecomment-2226809671
X-GitHub-Login: turtton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the advice.
My biggest mistake on this branch was using sync(merge) on github instead of rebase locally.
This caused me to go back a tremendous amount of commits to change previous commit messages, and somehow also caused a lot of conflicts.
I will be careful to do all my work locally from now on, and I will try lazygit. Sorry for the trouble.
