From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui: use `g_strcasecmp` instead of `strcasecmp`
Date: Thu, 30 Jan 2025 10:18:40 +0000
Message-ID: <375584.c2624073533@nixpkgs.nixlore.dev>
In-Reply-To: <375584@nixpkgs.nixlore.dev>
References: <375584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375584#issuecomment-2624073533
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would think the file is simply missing an `#include <strings.h>`, but I didn't check

it has the correct includes it just needs `_DEFAULT_SOURCE` defined, same as gcc given that they both use glibc.
