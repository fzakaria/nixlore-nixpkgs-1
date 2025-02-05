From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vista-fonts: rename from vistafonts
Date: Wed, 05 Feb 2025 05:23:30 +0000
Message-ID: <379048.c2635731238@nixpkgs.nixlore.dev>
In-Reply-To: <379048@nixpkgs.nixlore.dev>
References: <379048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379048#issuecomment-2635731238
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok.

Since we are touching the nix files, here's a list of things that might be great to do within this PR:

1. Replace sha256 by hash, use the new hash format 
2. Add missing phase hooks
