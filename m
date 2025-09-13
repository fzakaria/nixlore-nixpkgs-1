From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: fix fetchpatch2 example, warn about short hashes
Date: Sat, 13 Sep 2025 16:00:22 +0000
Message-ID: <416950.c3288572965@nixpkgs.nixlore.dev>
In-Reply-To: <416950@nixpkgs.nixlore.dev>
References: <416950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416950#issuecomment-3288572965
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should revert the original PR instead and adapt this admonition – it makes no sense to say that people should use `fetchpatch2` when it’s usually the wrong choice.
