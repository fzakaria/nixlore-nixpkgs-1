From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.dulwich: 0.21.7 -> 0.22.1
Date: Tue, 30 Apr 2024 08:31:53 +0000
Message-ID: <306291.c2084706078@nixpkgs.nixlore.dev>
In-Reply-To: <306291@nixpkgs.nixlore.dev>
References: <306291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306291#issuecomment-2084706078
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_(repost, hidden above)_ In the staging-next branch (https://github.com/NixOS/nixpkgs/pull/306080) the 0.21.7 version is [failing a test](https://hydra.nixos.org/build/257960612/nixlog/1/tail), probably due to some other python3Packages.* updates. So some change will be needed there soon, perhaps an update. (I hoped to merge staging-next into master within a couple days.)
