From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsclient-commands: init at unstable-2023-09-22
Date: Tue, 16 Jan 2024 04:36:02 +0000
Message-ID: <276376.c1893057798@nixpkgs.nixlore.dev>
In-Reply-To: <276376@nixpkgs.nixlore.dev>
References: <276376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276376#issuecomment-1893057798
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can follow this guide https://www.git-tower.com/learn/git/faq/git-squash/ and after you rebased look at your git history using `git log`, once you thin it is fine you can do a `git push`, you'll have to add `--force` because you are overriding history. Be careful when you put --force behind anything in git since it's one of the few ways you can actually loose data. If you want to learn more about git I can recommend https://ohmygit.org/ which is a interactive game (and packaged in nixpkgs so you can just do nix-shell -p oh-my-git and start playing)
