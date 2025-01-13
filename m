From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vfkit 0.6.0 on x86_64-darwin
Date: Mon, 13 Jan 2025 17:10:56 +0000
Message-ID: <373493.c2587701345@nixpkgs.nixlore.dev>
In-Reply-To: <373493@nixpkgs.nixlore.dev>
References: <373493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373493#issuecomment-2587701345
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, current master builds fine for me on `aarch64` as well as `x86_64` (via rosetta). On darwin 15.2 as well).

Do you have any overlays active that might affect things? 

As a quick workaround you might be able to disable this test (or all tests) locally for the moment.
