From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to fetchCargoVendor, batch 1
Date: Fri, 24 Jan 2025 22:44:30 +0000
Message-ID: <376038.c2613536331@nixpkgs.nixlore.dev>
In-Reply-To: <376038@nixpkgs.nixlore.dev>
References: <376038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376038#issuecomment-2613536331
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, didn't expect cargo to "break" its own implementation this quick after `fetchCargoVendor` was added...
`fetchCargoVendor` *should* be much more resilient in terms of FOD hashes, hopefully it is an OK "final" solution to this problem.

btw, is there / will there be a tracking issue for discoverability for out-of-tree consumers of nixpkgs?
