From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tectonic-unwrapped
Date: Mon, 24 Mar 2025 08:49:17 +0000
Message-ID: <392552.c2747333979@nixpkgs.nixlore.dev>
In-Reply-To: <392552@nixpkgs.nixlore.dev>
References: <392552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392552#issuecomment-2747333979
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are absolutely right! I assumed incorrectly that we were running on clang due to the fact that darwin builds (which always use the clang toolchain) also failed. So it seems there are two issues happening at the same time 😢 one is from upstream and can be fixed by #392621, while the other is a nixpkgs bug associated with `rustPlatform`...
