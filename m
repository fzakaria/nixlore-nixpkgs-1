From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] biome: 2.0.0 -> 2.0.6
Date: Tue, 08 Jul 2025 12:45:45 +0000
Message-ID: <422539.c3048807558@nixpkgs.nixlore.dev>
In-Reply-To: <422539@nixpkgs.nixlore.dev>
References: <422539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422539#issuecomment-3048807558
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@isabelroses, `commafeed` is already broken. Even their latest version (5.10.0) depends on biome `^1.9.4`. So, lint checks are failing on biome >= 2.0.0

However, there was a commit which bumps biome version in `commafeed`. Maybe, the next release will work fine with biome 2
