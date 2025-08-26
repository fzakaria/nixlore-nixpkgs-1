From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Tue, 26 Aug 2025 19:54:13 +0000
Message-ID: <306767.c3225539811@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-3225539811
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.hydraPlatforms` is not reliable enough – any other job can still pull it in and get it built and cached.

If this was packaging the original decompilation and not a modified fork, then the output produced by building it would be bit‐for‐bit identical to the copyrighted executable code in the original game. I really don’t think there’s any argument for the outputs of this derivation not being encumbered by proprietary copyright.
