From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: fix syntax error causing patches to not be applied
Date: Thu, 08 May 2025 16:14:26 +0000
Message-ID: <404700.c2863603945@nixpkgs.nixlore.dev>
In-Reply-To: <404700@nixpkgs.nixlore.dev>
References: <404700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404700#issuecomment-2863603945
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This depends on which channel advances first, see also https://status.nixos.org/
If you need this fix on unstable, you could either use `nixos-unstable-small` (which might be missing some package caches), or just wait another day.
