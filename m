From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anytype: 0.45.3 -> 0.46.4
Date: Fri, 02 May 2025 08:34:39 +0000
Message-ID: <399709.c2846666531@nixpkgs.nixlore.dev>
In-Reply-To: <399709@nixpkgs.nixlore.dev>
References: <399709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399709#issuecomment-2846666531
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds I do, I haven't encountered any issues when using the official server. Moreover, we are not doing anything unusual with the packaging - most of the code is self-contained Rust and Go, so any bugs should be the same as upstream builds. My issues stem from using a very experimental self-hosted setup, and I take that as a signal that I will not be upstreaming that part of the Anytype stack into nixpkgs anytime soon.
