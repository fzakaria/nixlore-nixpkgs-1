From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: use CARGO_BUILD_RUSTFLAGS
Date: Wed, 18 Oct 2023 09:32:02 +0000
Message-ID: <261727.c1768056759@nixpkgs.nixlore.dev>
In-Reply-To: <261727@nixpkgs.nixlore.dev>
References: <261727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261727#issuecomment-1768056759
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find where this is implemented but there's a unit test covering this exact scenario: https://github.com/rust-lang/cargo/blob/a275529de24d893a9a6090f1d521822589e22a14/tests/testsuite/cargo_config/mod.rs#L294-L324

Edit: Sorry, one test above. Typing this from my phone.
