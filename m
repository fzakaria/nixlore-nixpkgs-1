From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: suffix PATH rather than prefix
Date: Wed, 01 Jan 2025 19:56:53 +0000
Message-ID: <370022.c2567128013@nixpkgs.nixlore.dev>
In-Reply-To: <370022@nixpkgs.nixlore.dev>
References: <370022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370022#issuecomment-2567128013
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I would prefer if user would just override the package because it's sneaky if the nix version changes without the user knowing and there might be subtle differences between versions. The re-build of this package is very fast.
