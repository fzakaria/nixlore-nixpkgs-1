From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Sat, 13 Apr 2024 13:41:00 +0000
Message-ID: <299409.c2053650225@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#issuecomment-2053650225
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They can, but you need to use `ipv4.fromCidrString = ` for now. This is also how `lib.path.subpath.isValid` works: https://github.com/NixOS/nixpkgs/blob/f8e37ff58679c837518eab9bbe6dd629a08ad89d/lib/path/default.nix#L447
