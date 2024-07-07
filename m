From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: remove FOD
Date: Sun, 07 Jul 2024 16:41:36 +0000
Message-ID: <325301.c2212504423@nixpkgs.nixlore.dev>
In-Reply-To: <325301@nixpkgs.nixlore.dev>
References: <325301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325301#issuecomment-2212504423
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It being a FOD reduces the amount of rebuilds across arches somewhat significantly. We should be a little careful here.

Can you elaborate? `linux-firmware` itself isn't really consumed by any other derivations, except in things like ISO images etc - which usually change all the time anyways.
