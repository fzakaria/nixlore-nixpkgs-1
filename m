From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot-builder: fix installed_match regex
Date: Sat, 13 Jul 2024 07:08:37 +0000
Message-ID: <326695.c2226802811@nixpkgs.nixlore.dev>
In-Reply-To: <326695@nixpkgs.nixlore.dev>
References: <326695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326695#issuecomment-2226802811
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case you run into this the next time, here is what you can do.

git rebase -i HEAD~2

And put the keyword `reword` in front of all commits in the interactive rebase editor.
Than you can use `git commit --ammend` and `git rebase --continue` to fixup commit message.
If you find this to tedious, have a look at https://github.com/jesseduffield/lazygit
