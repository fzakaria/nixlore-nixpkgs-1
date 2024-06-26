From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-run: remove from nodePackages
Date: Wed, 26 Jun 2024 22:50:22 +0000
Message-ID: <322574.c2192746638@nixpkgs.nixlore.dev>
In-Reply-To: <322574@nixpkgs.nixlore.dev>
References: <322574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322574#issuecomment-2192746638
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Why?
> 2. Fix the merge conflicts.

1: To reduce the number of packages in the node-packages set. It's hard to maintain and has many longstanding issues. There's a tracking issue for removing packages from the set at #229475.

2: will do as soon as I can.
