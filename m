From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Sat, 03 Aug 2024 03:11:51 +0000
Message-ID: <323927.c2266348060@nixpkgs.nixlore.dev>
In-Reply-To: <323927@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#issuecomment-2266348060
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @taha-yassine, I've ported `aider` on `0.47.0` (released only a few days ago) in a branch of my nixpkgs fork.

I think it is worth checking out, as it adds a bunch of changes such as using pyproject, replacing
python3.pkgs with python311Packages (pinned due to tree-sitter not supported on python3.12) and other minor changes.

Most importantly, I was able to enables testing, with only a couple of deselected tests.
Feel free to takes this edits to add them here

PS: welcome from a rennais!
