From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape-extensions.inkstitch: fix editor opening
Date: Fri, 20 Dec 2024 11:53:52 +0000
Message-ID: <366606.c2556855098@nixpkgs.nixlore.dev>
In-Reply-To: <366606@nixpkgs.nixlore.dev>
References: <366606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366606#issuecomment-2556855098
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's on me, we didn't test properly.
The dependencies have to be present at build time, which we forgot.

The current version (with #366537 cherry-picked) works for me. Does it for you?
Tested: About, Simulator, Params view, PDF export

As I have already maintained a nixpkgs inkstitch out-of-tree for over 2 years, I have added myself to the maintainer list.
(I have no experience with this beyond reading the guide. If this is the wrong place/PR to do that, please tell me.)
