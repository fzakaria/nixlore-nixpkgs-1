From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: envision-unwrapped
Date: Fri, 10 Jan 2025 04:11:34 +0000
Message-ID: <372527.c2581704942@nixpkgs.nixlore.dev>
In-Reply-To: <372527@nixpkgs.nixlore.dev>
References: <372527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372527#issuecomment-2581704942
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, the patch _isn't_ applied by the module? I know that I have a module somewhere that does that and it's cursed and I should really make the patched derivation its own package so it gets built by nixpkgs-review. I'll fix the patch, and see how it was possible for this to get broken in the first place.
