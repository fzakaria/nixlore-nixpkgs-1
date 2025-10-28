From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Tue, 28 Oct 2025 22:29:27 +0000
Message-ID: <420575.c3458817625@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-3458817625
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d be really reluctant to extend the amount by which we mix `meta` and other derivation fields after the freeze, given the previous issues we’ve had with eval problems on https://github.com/NixOS/nixpkgs/pull/454333 and the concerns raised about the new behaviour for `meta.mainProgram` on https://github.com/NixOS/nixpkgs/pull/412768 (see also https://github.com/NixOS/nixpkgs/pull/430810). I think this should definitely wait for branch‐off even if consensus on the approach is reached.
