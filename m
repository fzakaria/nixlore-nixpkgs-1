From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swtpm: fixup tpm2_avoid_da_lockout test
Date: Wed, 11 Jun 2025 16:50:36 +0000
Message-ID: <415893.c2963528974@nixpkgs.nixlore.dev>
In-Reply-To: <415893@nixpkgs.nixlore.dev>
References: <415893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415893#issuecomment-2963528974
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! This is fine for unstable, but as I said in https://github.com/NixOS/nixpkgs/pull/415663#issuecomment-2962751306 for stable we shouldn't be doing a libtpms update that has breaking changes (as this evidently was), so I don't think this change should be backported.
