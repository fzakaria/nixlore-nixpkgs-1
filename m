From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.4.33 -> 1.4.35
Date: Wed, 15 May 2024 07:20:46 +0000
Message-ID: <308922.c2111767263@nixpkgs.nixlore.dev>
In-Reply-To: <308922@nixpkgs.nixlore.dev>
References: <308922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308922#issuecomment-2111767263
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke darwin, though (because fuse was added as a build input..)
