From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: fix to reserve correct number of inodes
Date: Tue, 10 Mar 2026 09:48:13 +0000
Message-ID: <295874.c4030051924@nixpkgs.nixlore.dev>
In-Reply-To: <295874@nixpkgs.nixlore.dev>
References: <295874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295874#issuecomment-4030051924
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated your work [here](https://github.com/awakesecurity/nixpkgs/pull/280/changes), tested it, and it works for my use case

Thanks @chessai-ar for catching this. I updated the PR with your changes (with some minor rephrasing in comments/logging for consistency, hope you don't mind).
