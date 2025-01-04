From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] houdini: 20.5.370 -> 20.5.445
Date: Sat, 04 Jan 2025 12:10:19 +0000
Message-ID: <361799.c2571269840@nixpkgs.nixlore.dev>
In-Reply-To: <361799@nixpkgs.nixlore.dev>
References: <361799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361799#issuecomment-2571269840
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need an older version of houdini. Now I need to set `outputHash = null` to `overrideAttrs`.

It doesn't make much inconviniences, but it feels strange to set `outputHash` for a local build result.
