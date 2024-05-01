From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.dulwich: 0.21.7 -> 0.22.1
Date: Wed, 01 May 2024 07:57:02 +0000
Message-ID: <306291.c2088114543@nixpkgs.nixlore.dev>
In-Reply-To: <306291@nixpkgs.nixlore.dev>
References: <306291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306291#issuecomment-2088114543
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (repost, hidden above) In the staging-next branch (https://github.com/NixOS/nixpkgs/pull/306080) the 0.21.7 version is [failing a test](https://hydra.nixos.org/build/257960612/nixlog/1/tail), probably due to some other python3Packages.* updates. So some change will be needed there soon, perhaps an update. (I hoped to merge staging-next into master within a couple days.)

@vcunat Actually it is resolved in 48e9da634f96ba306030ebcebf6fa74ea51672ab, but I cannot find this commit in `staging-next` even though GitHub GUI shows it is in there.
