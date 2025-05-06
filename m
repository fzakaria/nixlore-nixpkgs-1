From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.IOPty: upgrade to 1.20
Date: Tue, 06 May 2025 19:28:55 +0000
Message-ID: <369330.c2855696930@nixpkgs.nixlore.dev>
In-Reply-To: <369330@nixpkgs.nixlore.dev>
References: <369330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369330#issuecomment-2855696930
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we getting rid of IO:Pty completely?

We aren't getting rid of it -- we merely make it an alias of the IOTty package given that they are both the same usptream source.
