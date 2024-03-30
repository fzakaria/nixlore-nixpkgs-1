From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rerun-sdk: fix -liconv on darwin
Date: Sat, 30 Mar 2024 02:06:45 +0000
Message-ID: <300142.c2027878169@nixpkgs.nixlore.dev>
In-Reply-To: <300142@nixpkgs.nixlore.dev>
References: <300142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300142#issuecomment-2027878169
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Top-level `rerun` is broken too:
- https://hydra.nixos.org/build/254009989/nixlog/1 
- https://hydra.nixos.org/build/253742851/nixlog/2
