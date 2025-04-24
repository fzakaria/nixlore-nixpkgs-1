From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: 0.8.2 -> 0.8.2-unstable-2025-04-14
Date: Thu, 24 Apr 2025 09:04:06 +0000
Message-ID: <394720.c2826897840@nixpkgs.nixlore.dev>
In-Reply-To: <394720@nixpkgs.nixlore.dev>
References: <394720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394720#issuecomment-2826897840
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada quickwit currently targets 1.86, so I think things will work as expected; at least the test affected by the change in IpAddr Hashing will pass.
https://github.com/quickwit-oss/quickwit/blob/main/quickwit/rust-toolchain.toml
