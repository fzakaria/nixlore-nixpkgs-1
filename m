From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] chromedriver,chromium: 122.0.6261.128 -> 123.0.6312.58
Date: Thu, 21 Mar 2024 20:14:37 +0000
Message-ID: <297543.c2013642342@nixpkgs.nixlore.dev>
In-Reply-To: <297543@nixpkgs.nixlore.dev>
References: <297543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297543#issuecomment-2013642342
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`OsStr::from_encoded_bytes_unchecked`](https://doc.rust-lang.org/nightly/std/ffi/struct.OsStr.html#method.from_encoded_bytes_unchecked) and [`OsStr::as_encoded_bytes`](https://doc.rust-lang.org/nightly/std/ffi/struct.OsStr.html#method.as_encoded_bytes) are present as of `1.74` according to the linked docs, so the referenced pull request should work.
