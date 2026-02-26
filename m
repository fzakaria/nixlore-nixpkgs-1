From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: 0.8.2 -> 0.8.2-unstable-2025-04-14
Date: Thu, 26 Feb 2026 17:06:18 +0000
Message-ID: <394720.c3967951506@nixpkgs.nixlore.dev>
In-Reply-To: <394720@nixpkgs.nixlore.dev>
References: <394720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394720#issuecomment-3967951506
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt nice to see this PR still alive 😄 this failed to build with some tokio errors, could you tag on an
`env.RUSTFLAGS = "--cfg tokio_unstable";`?
