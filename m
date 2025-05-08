From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.184.10 -> 0.185.15
Date: Thu, 08 May 2025 16:25:57 +0000
Message-ID: <404938.c2863633516@nixpkgs.nixlore.dev>
In-Reply-To: <404938@nixpkgs.nixlore.dev>
References: <404938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404938#issuecomment-2863633516
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also @TomaSajt i experimented with patching the cargo.lock / cargo.toml directly, and couldn't get it to work. Either way, it would be pretty bad form to include that sort of fix to nixpkgs.

I agree it's very hacky, but I don't think it's necessarily wrong to include in nixpkgs, IMO.
(There are already other patches like this, all of which my fix PR gets rid of)

If we're lucky, the git based crate only contains changes compared to the crates-io crate that don't change the API.
Sadly, we were not lucky in this case.
