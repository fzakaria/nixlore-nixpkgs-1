From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: use tmpfiles
Date: Tue, 07 Jan 2025 18:47:43 +0000
Message-ID: <365937.c2575998587@nixpkgs.nixlore.dev>
In-Reply-To: <365937@nixpkgs.nixlore.dev>
References: <365937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365937#issuecomment-2575998587
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have cherry-picked it on top of recent nixos-unstable. Sounds like a reasonable change to me.
As there is now also the `dataDir` configurable and created via tmpfiles  it needs to resolve the conflict, after that i will approve it.
