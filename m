From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pdns-recursor: generate configuration in YAML
Date: Tue, 18 Feb 2025 11:44:07 +0000
Message-ID: <377801.c2665431079@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801#issuecomment-2665431079
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks generally good, thank you! Two points:

1. I would keep the existing options because they're convenient, even if they can be mapped 1:1 to YAML settings (I didn't remove them when implementing RFC 042 with the INI settings).

2. ncdns is broken because the `forward_zones_recurse` is no longer a string.
