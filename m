From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwhich: 0.21.1 -> 0.22.2
Date: Wed, 31 Jan 2024 00:13:09 +0000
Message-ID: <284761.c1918130049@nixpkgs.nixlore.dev>
In-Reply-To: <284761@nixpkgs.nixlore.dev>
References: <284761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284761#issuecomment-1918130049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> were you aware of the release notes for v0.22.2 and the new way to generate shell completions and the man page, listed as the one and only change between v0.22.1 and v0.22.212?

No, I wasn't. I've read https://github.com/imsnif/bandwhich/releases/tag/v0.22.0 and the diff listed in the commit. I think between me reading the release notes and running ``nix-update --build --commit`` the patch releases happened and I didn't notice that. 😔

> Also, would you mind adding release note links to your commit message/PR, in addition to the link of the diff, where possible, in the future?

I am usually using nix-update to add those in a consistent style and to make it unlikely that I am missing them. It would be great if it would be doing that, too otherwise I probably miss them from time to time. 😅
