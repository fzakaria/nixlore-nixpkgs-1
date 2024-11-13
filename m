From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: 23.1.0 -> 23.2.0
Date: Wed, 13 Nov 2024 17:19:40 +0000
Message-ID: <355273.c2474263307@nixpkgs.nixlore.dev>
In-Reply-To: <355273@nixpkgs.nixlore.dev>
References: <355273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355273#issuecomment-2474263307
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please note that the nodejs_23 on staging will require a fixup (i.e. the revert removed you added here) when master gets merged into staging (happens every few hours via some automation).

There's going to be a git conflict to resolve, which IIUC will result in the bot giving up the merge and instead post a comment in `#105153`. I don't think I can do the git conflict resolution in a PR, can I?
