From: "dannylin108" <dannylin108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Branch `nixpkgs-25.05-darwin` use 25.11 version while build
Date: Mon, 26 May 2025 11:52:47 +0000
Message-ID: <409677.c2909467238@nixpkgs.nixlore.dev>
In-Reply-To: <409677@nixpkgs.nixlore.dev>
References: <409677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409677#issuecomment-2909467238
X-GitHub-Login: dannylin108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> The error literally tells you what to fix, don't mix stable hm with unstable nixpkgs. And this error still has nothing to do with nixpkgs.

Take a look at my configs again, where am I mixing them? My system flake defines nixpkgs as nixos-25.05 branch, my home-manager is also release-25.05 and follows that stable nixpkgs.

But home-manager is complaining that nixos-25.05 nixpkgs are exposing themselves as 25.11
