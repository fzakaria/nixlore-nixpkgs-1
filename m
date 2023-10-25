From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/virtualisation/nixos-containers: add systemCallFilter option, remove null checks
Date: Wed, 25 Oct 2023 17:22:12 +0000
Message-ID: <263222.c1779729189@nixpkgs.nixlore.dev>
In-Reply-To: <263222@nixpkgs.nixlore.dev>
References: <263222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263222#issuecomment-1779729189
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it will require a forcepush as you are now not only appending commits, but rewriting them. Have a look into "interactive rebasing".

Also, just be careful to not rebase 1000 commits (or something) and then forcepush, because everyone will get pinged. This happens regularly, and we have to lock down the PRs and ask people to open new ones because of all the noise it generates. If you mark it as draft first, people won't get pinged until you remark it as ready for release, which gives you a sort of safety net.
