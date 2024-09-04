From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptables: add `meta.mainProgram`
Date: Wed, 04 Sep 2024 01:30:39 +0000
Message-ID: <339332.c2327734301@nixpkgs.nixlore.dev>
In-Reply-To: <339332@nixpkgs.nixlore.dev>
References: <339332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339332#issuecomment-2327734301
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant that's fair, but I also think that the most used program is absolutely going to be `iptables`, and isn't that what `meta.mainProgram` is for? It also doesn't really hurt to add it, as people can just specify the path to the binary they want if it isn't `iptables`, and it makes it easier for people making scripts to be able to use `lib.getExe`.
