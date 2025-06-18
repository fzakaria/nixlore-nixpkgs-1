From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat(buildGoModule): add goModules (dependency FOD) to passthru
Date: Wed, 18 Jun 2025 17:05:03 +0000
Message-ID: <417855.c2985063096@nixpkgs.nixlore.dev>
In-Reply-To: <417855@nixpkgs.nixlore.dev>
References: <417855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417855#issuecomment-2985063096
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don't know what I was thinking. A colleague told me that adding this to `passthru` is unnecessary since `goModules` can already be accessed like `nix build .\#${GO_APP}.goModules`. So.... this work is totally unnecessary.
