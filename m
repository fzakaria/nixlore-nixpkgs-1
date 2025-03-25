From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: use Darwin architecture names for `config` and `uname`
Date: Tue, 25 Mar 2025 22:07:01 +0000
Message-ID: <393213.c2752658748@nixpkgs.nixlore.dev>
In-Reply-To: <393213@nixpkgs.nixlore.dev>
References: <393213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393213#issuecomment-2752658748
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks fine to me but before merging, I think we should test whether things actually build. Especially things that people really care about. The smaller stuff should be fine, should be like a couple things just to know whether this works.

Another thing is, we might want to throw in a warning or error if someone does try `aarch64-darwin` instead of `arm64-darwin`.
