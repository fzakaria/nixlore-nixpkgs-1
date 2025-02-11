From: "mohammed90" <mohammed90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate at build-time
Date: Tue, 11 Feb 2025 09:42:49 +0000
Message-ID: <377075.c2650281621@nixpkgs.nixlore.dev>
In-Reply-To: <377075@nixpkgs.nixlore.dev>
References: <377075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377075#issuecomment-2650281621
X-GitHub-Login: mohammed90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `caddy adapt`, which validates the config itself

That's not what `adapt` does. It doesn't validate config. It only converts it from whatever format the specified adapter accepts to JSON. The validation is something separate.
