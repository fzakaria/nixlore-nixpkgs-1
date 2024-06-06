From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: accept fixed-point function argument
Date: Thu, 06 Jun 2024 09:41:46 +0000
Message-ID: <317559.c2151853880@nixpkgs.nixlore.dev>
In-Reply-To: <317559@nixpkgs.nixlore.dev>
References: <317559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317559#issuecomment-2151853880
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change unfortunately degrades performance slightly according to `$NIX_SHOW_STATS`. There might be a way to get it back by tweaking the internals of `buildGoPackage` but I don't want to do that for this PR.
