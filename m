From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: albert
Date: Fri, 20 Dec 2024 10:22:37 +0000
Message-ID: <366759.c2556705556@nixpkgs.nixlore.dev>
In-Reply-To: <366759@nixpkgs.nixlore.dev>
References: <366759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366759#issuecomment-2556705556
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is most likely caused by your network configuration as everything builds okay from my end. You can perhaps try [changing your DNS](https://discourse.nixos.org/t/sporadic-network-issues/29532/4?u=eljamm) and see if that works.

By the way, `r-ryantm` is not a maintainer, but rather a bot that automatically opens PRs for package updates.
