From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: 0.14.4 -> 0.14.5, fix update script, tweak
Date: Thu, 02 Jan 2025 19:51:36 +0000
Message-ID: <370340.c2568292446@nixpkgs.nixlore.dev>
In-Reply-To: <370340@nixpkgs.nixlore.dev>
References: <370340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370340#issuecomment-2568292446
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks fine to me.  I ran the binary locally and ran the passthru tests.

(I had trouble actually running any notebook because of a `hex` incompatibility of some sort.  I deleted `~/.mix` and everything worked fine after.  I suspect this was because of the elixir version bump in 24.11 and was unrelated to this PR.)
