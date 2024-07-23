From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badlion-client: 3.15.0 -> 4.3.0
Date: Tue, 23 Jul 2024 23:01:16 +0000
Message-ID: <315505.rc1688811700@nixpkgs.nixlore.dev>
In-Reply-To: <315505.patch.e1f0444f49e6@nixpkgs.nixlore.dev>
References: <315505@nixpkgs.nixlore.dev> <315505.patch.e1f0444f49e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315505#discussion_r1688811700
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/badlion-client/default.nix b/pkgs/games/badlion-client/default.nix

The meta mainProgram information could be added:

``` nix
mainProgram = pname;
```
