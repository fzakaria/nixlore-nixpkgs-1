From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.withPackages: do not override .out, .all attributes
Date: Sun, 31 Mar 2024 14:58:02 +0000
Message-ID: <296751.c2028787065@nixpkgs.nixlore.dev>
In-Reply-To: <296751@nixpkgs.nixlore.dev>
References: <296751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296751#issuecomment-2028787065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be similar to https://github.com/NixOS/nix/issues/9882 and some things could have been missed in https://github.com/NixOS/nix/pull/9884 . I can only reproduce this with nix 2.20 and 2.21, 2.19 works fine.
