From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim-unwrapped: 0.12.7 -> 0.13.0
Date: Thu, 10 Dec 2026 11:06:36 +0000
Message-ID: <599971.c7583918806@nixpkgs.nixlore.dev>
In-Reply-To: <599971@nixpkgs.nixlore.dev>
References: <599971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599971#issuecomment-7583918806
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210110636.cXRxcMyEg7tuf3I_KRwMrTV5UIheY7DOwGZZzAWiDwY@z>

Thanks for the pointer. I synced the 0.13.0 inputs as neovim-nightly-overlay does. Neovim-unwrapped and neovim build and pass their tests, but the full review hangs on neovide. Should this be handled here or as a known downstream issue? The neovim package is green; I'm also running a targeted -p neovim review.
