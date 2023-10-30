From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] imagemagick: 7.1.1-19 -> 7.1.1-21
Date: Mon, 30 Oct 2023 07:30:52 +0000
Message-ID: <263344.c1784623998@nixpkgs.nixlore.dev>
In-Reply-To: <263344@nixpkgs.nixlore.dev>
References: <263344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263344#issuecomment-1784623998
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this apparently got us back to `convert: time limit exceeded` (#263157).  Why are we doing such things to 23.05 repeatedly?

https://hydra.nixos.org/build/239665773/nixlog/1/tail
