From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: backport patch for GHSA-f946-j5j2-4w5m
Date: Wed, 02 Jul 2025 14:14:22 +0000
Message-ID: <421774.c3028045406@nixpkgs.nixlore.dev>
In-Reply-To: <421774@nixpkgs.nixlore.dev>
References: <421774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421774#issuecomment-3028045406
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But using the limit deemed safe by upstream shouldn't actually break anything.

You can argue that it won't break anything useful, but it intentionally breaks some (hopefully useless) monstrous expressions within the safety margin between what won't work anyway due to overflow and what won't work due to the hardcoded limit.
