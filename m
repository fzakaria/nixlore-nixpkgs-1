From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ark-pixel-font: dependencies update and fix
Date: Thu, 06 Jun 2024 01:29:36 +0000
Message-ID: <317143.r2100600324@nixpkgs.nixlore.dev>
In-Reply-To: <317143@nixpkgs.nixlore.dev>
References: <317143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317143#pullrequestreview-2100600324
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need to add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix otherwise the evaluation breaks trying to resolve `TakWolf`. add a commit to this PR with a commit message: `maintainers: add TakWolf` that adds your info to the `maintainers-list.nix`
