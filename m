From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govulncheck: Use latest go
Date: Mon, 24 Feb 2025 12:54:28 +0000
Message-ID: <384736.c2678337100@nixpkgs.nixlore.dev>
In-Reply-To: <384736@nixpkgs.nixlore.dev>
References: <384736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384736#issuecomment-2678337100
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jimmidyson is there a specific reason this is necessary? If I had to guess I'd say maybe it fails to analyze newer copies of go than the copy it's built with?
If that's the case we might want to add a note to the main go packages to bump this to whatever latest buildGoModule when go itself is updated

Also @SuperSandro2000 do we still prefer changing go version in all-packages.nix?
