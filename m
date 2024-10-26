From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versatiles: init at 0.12.10
Date: Sat, 26 Oct 2024 23:15:36 +0000
Message-ID: <350343.c2439764363@nixpkgs.nixlore.dev>
In-Reply-To: <350343@nixpkgs.nixlore.dev>
References: <350343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350343#issuecomment-2439764363
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #350343 and the [`versatiles: adding changelog link`](https://github.com/NixOS/nixpkgs/pull/350343/commits/c45f3ffadf95a1228c058cb4660d979bfc4ab74f) commit in mind: Maybe take a look at the `git rebase --interactive HEAD~3` command (where `HEAD~3` is the number of commits but there are a number of options to specify which commits you want to interact with). This allows you to edit, reword, squash and do other stuff with commits :)
