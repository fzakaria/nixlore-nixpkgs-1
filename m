From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: fix hash mismatch on case-insensitive filesystems
Date: Thu, 15 Aug 2024 09:09:10 +0000
Message-ID: <334347.c2290939781@nixpkgs.nixlore.dev>
In-Reply-To: <334347@nixpkgs.nixlore.dev>
References: <334347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334347#issuecomment-2290939781
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where is `README.md` coming from actually? The native-windows-gui repo seems to only have `readme.md`s, though 1.0.13, the version on crates.io, is not a tag in the repo.

I also checked `Cargo.toml`s, one of the issues mentioned problems when those contained a different case for README files but none of them seem to mention any.
