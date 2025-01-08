From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isa-l: 2.31.0-unstable-2024-04-25 -> 2.31.1
Date: Wed, 08 Jan 2025 12:52:14 +0000
Message-ID: <371486.c2577601034@nixpkgs.nixlore.dev>
In-Reply-To: <371486@nixpkgs.nixlore.dev>
References: <371486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371486#issuecomment-2577601034
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @infinisil I moved this package to `by-name` but `nixpkgs-vet` is not too happy with https://github.com/NixOS/nixpkgs/pull/371486/files#diff-4ff6bce8809b770e3bcac65f24e9d3502e23f9a594912b7f20a0b1ddd9c45d58R59...
> Any idea ?

You could use `pkgs.path + "/lib"` instead
