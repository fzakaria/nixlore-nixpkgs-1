From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wakapi: StateDirectory is not set
Date: Wed, 09 Oct 2024 03:41:29 +0000
Message-ID: <347393.c2401206654@nixpkgs.nixlore.dev>
In-Reply-To: <347393@nixpkgs.nixlore.dev>
References: <347393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347393#issuecomment-2401206654
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I would assume so. The module sets `StateDirectoryMode` so I assume the service uses it's `StateDirectory`.
