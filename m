From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.beta: 550.40.07 -> 555.42.02
Date: Thu, 25 Jul 2024 21:04:18 +0000
Message-ID: <313440.c2251393272@nixpkgs.nixlore.dev>
In-Reply-To: <313440@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440#issuecomment-2251393272
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was about to argue this is a release with new functionality (Wouldn't explicit sync count as "new functionality?"), but I'm guessing there's breaking changes and that's why it's blocked from stable?

I don't know if there are breaking changes.
But IMHO it's relatively simple:
- you want new versions? Use `nixos-unstable`
- you want a stable system, without a lot of changes? Use the release branches

Because of generations and the ease of rollbacks it's also not very scary to be on unstable.
