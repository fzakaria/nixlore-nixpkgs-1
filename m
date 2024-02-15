From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 23.3.4 -> 24.0.0
Date: Thu, 15 Feb 2024 12:30:23 +0000
Message-ID: <285595.c1946005099@nixpkgs.nixlore.dev>
In-Reply-To: <285595@nixpkgs.nixlore.dev>
References: <285595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285595#issuecomment-1946005099
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are more potential quirks here: at the very least, we want to build NVK now, which makes Rust (and a bunch of crates) a proper dependency, and then there's potential implications for musl and cross builds that I'm still looking into.
