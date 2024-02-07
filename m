From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gitsigns: add git as a dependency
Date: Wed, 07 Feb 2024 17:04:33 +0000
Message-ID: <285747.c1932495684@nixpkgs.nixlore.dev>
In-Reply-To: <285747@nixpkgs.nixlore.dev>
References: <285747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285747#issuecomment-1932495684
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is unsure whereas the binary will be correctly propagated.

currently it wouldn't because of how `dependencies` work, I opened #208029 a while ago to try to implement this as `pathDependencies`, but it kinda just went stale
