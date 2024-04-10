From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-check-by-name: 0.1.0 -> 0.1.1
Date: Wed, 10 Apr 2024 15:30:01 +0000
Message-ID: <303140.c2047864904@nixpkgs.nixlore.dev>
In-Reply-To: <303140@nixpkgs.nixlore.dev>
References: <303140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303140#issuecomment-2047864904
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're still [figuring out changelogs](https://github.com/NixOS/nixpkgs-check-by-name/issues/38) for nixpkgs-check-by-name, so for now I'll just briefly mention the main changes manually:
- Print relative paths in Nix expressions the same in all error messages by @willbush in https://github.com/NixOS/nixpkgs-check-by-name/pull/33
- Don't show Nix evaluation stderr if there's no failure, avoiding a bunch of warning traces by @infinisil in https://github.com/NixOS/nixpkgs-check-by-name/pull/35
