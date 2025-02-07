From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turn-rs: 3.2.0 -> 3.3.3
Date: Fri, 07 Feb 2025 13:29:06 +0000
Message-ID: <373731.c2642937199@nixpkgs.nixlore.dev>
In-Reply-To: <373731@nixpkgs.nixlore.dev>
References: <373731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373731#issuecomment-2642937199
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Bot-wxt1221 could you please add `cargoBuildFlags` with `--all-features` flag? the tests fail because api is disabled by default.

https://github.com/mycrl/turn-rs/blob/5d3cdab206b0a3aaf20718dc1b018f2e692520b9/README.md?plain=1#L140
