From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperftools: split output
Date: Wed, 04 Dec 2024 09:44:55 +0000
Message-ID: <334825.c2516716444@nixpkgs.nixlore.dev>
In-Reply-To: <334825@nixpkgs.nixlore.dev>
References: <334825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334825#issuecomment-2516716444
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  And the whole thing is pointless if nobody is going to merge it anyway.

You can post it on discourse "prs ready for review" and matrix #review-requests channels. And reach out to @vcunat on matrix or discourse for a review request.
It is not pointless, please don't think that way, everyone with a commit access is a volunteer and I'm sure you already know that.

> I'm not sure if it makes sense to keep doing this here or to open a new PR though.

You can do it in this pr.

Just a headsup.

There is a treewide nixfmt pr which will conflict with this soon https://discourse.nixos.org/t/nix-formatting-team-treewide-nixpkgs-formatting/56666 as it is touching by-name/gperftools/package.nix as well. It will get merged on Dec 11 (mentioned in the discourse post)
So you might have to fix conflicts again or you can adapt it right now.

And I am not a commiter, just came across your pr.
