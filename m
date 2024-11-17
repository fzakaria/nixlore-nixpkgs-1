From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pay-respects: actually import the module
Date: Sun, 17 Nov 2024 23:09:36 +0000
Message-ID: <356231.c2481664597@nixpkgs.nixlore.dev>
In-Reply-To: <356231@nixpkgs.nixlore.dev>
References: <356231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356231#issuecomment-2481664597
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed they've also updated the package too if we wanted to bump the version too in this pr

I'd like to keep this as small as possible. The bump can be split into another PR, since it shouldn't be backported into 24.11 (as 0.5 contains major changes)
