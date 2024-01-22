From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: 0.7.0 -> 0.7.1
Date: Mon, 22 Jan 2024 09:55:57 +0000
Message-ID: <280515.c1903632155@nixpkgs.nixlore.dev>
In-Reply-To: <280515@nixpkgs.nixlore.dev>
References: <280515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280515#issuecomment-1903632155
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `0.7.1` slightly change `build.rs` and broke the stripping. Proposed the fix for `x86_64-darwin` as https://github.com/NixOS/nixpkgs/pull/282849.
