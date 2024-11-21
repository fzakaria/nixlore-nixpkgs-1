From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: avrlibc
Date: Thu, 21 Nov 2024 21:30:25 +0000
Message-ID: <357993.c2492377554@nixpkgs.nixlore.dev>
In-Reply-To: <357993@nixpkgs.nixlore.dev>
References: <357993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357993#issuecomment-2492377554
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, using `--impure`:

> Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake, then pass `--impure` in order to allow use of environment variables.
