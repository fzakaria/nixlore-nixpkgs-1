From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiramisu: 2.0.20211107 -> 2.0-unstable-2023-03-29
Date: Mon, 08 Apr 2024 01:54:08 +0000
Message-ID: <302397.c2041728453@nixpkgs.nixlore.dev>
In-Reply-To: <302397@nixpkgs.nixlore.dev>
References: <302397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302397#issuecomment-2041728453
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Use a commit since the last release
> 
> Can this be provided as a patch via `fetchpatch`?

That would require [multiple patches](https://github.com/Sweets/tiramisu/compare/2.0.20211107...master), unless we squash them all into one.
