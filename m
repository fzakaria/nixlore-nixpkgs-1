From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Mon, 11 Mar 2024 12:05:49 +0000
Message-ID: <291640.c1988288612@nixpkgs.nixlore.dev>
In-Reply-To: <291640@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#issuecomment-1988288612
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> weird, I can’t reproduce this in macOS VM (but then I guess it may have relaxed security constraints).

I have SIP enabled, which would be the MacOS default, and I have the sandbox enabled too.

> Do other .NET packages work for you (e.g. jellyfin)?

Yes, `nix run 'github:NixOS/nixpkgs#jellyfin'` executes fine.
