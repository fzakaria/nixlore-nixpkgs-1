From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqitchPg does not work on NixOS 23.11
Date: Wed, 20 Dec 2023 15:16:38 +0000
Message-ID: <275647.c1864650384@nixpkgs.nixlore.dev>
In-Reply-To: <275647@nixpkgs.nixlore.dev>
References: <275647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275647#issuecomment-1864650384
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, I'm having some problems reproducing this:

On d02ffbbe834b (latest 23.11):
```
$ nix build .#sqitchPg; and result/bin/sqitch --version                                                                                                                                                                                                                                           
.sqitch-wrapped (App::Sqitch) v1.4.0

```

On 7d1cd12633cb12eb05014ccd33d6931691b52ce9 (latest master):
```
$ nix build .#sqitchPg; and result/bin/sqitch --version                                                                                                                                                                                                                                                  
.sqitch-wrapped (App::Sqitch) v1.4.0
```

Can you confirm the commit you're on?
