From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add protoc-go-inject-tag to nixpkgs
Date: Sun, 03 Mar 2024 18:44:20 +0000
Message-ID: <292481.c1975257469@nixpkgs.nixlore.dev>
In-Reply-To: <292481@nixpkgs.nixlore.dev>
References: <292481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292481#issuecomment-1975257469
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all the files look good, one last step, you need to squash the last two commits together so you have:
1. one commit adding yourself to `maintainers`
2. a second commit adding the file

i believe `git rebase -i` is the reccomended method for this.
