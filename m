From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi-unwrapped: auto update cargo.lock
Date: Mon, 18 Nov 2024 20:49:48 +0000
Message-ID: <332269.c2484101962@nixpkgs.nixlore.dev>
In-Reply-To: <332269@nixpkgs.nixlore.dev>
References: <332269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332269#issuecomment-2484101962
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a new `useFetchCargoVendor` fetcher that can handle git deps:

https://github.com/NixOS/nixpkgs/blob/45533e4b16bcdafbd28eec81cc959028e8e9982c/doc/languages-frameworks/rust.section.md?plain=1#L66-L75

Perhaps we can rewrite this PR to simply include or remove it as needed.
