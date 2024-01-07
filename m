From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box2d: 2.3.1 -> 2.4.1
Date: Sun, 07 Jan 2024 00:24:09 +0000
Message-ID: <278856.c1879891571@nixpkgs.nixlore.dev>
In-Reply-To: <278856@nixpkgs.nixlore.dev>
References: <278856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278856#issuecomment-1879891571
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like it needs something from `darwin.apple_sdk.frameworks`? At least `Carbon`… (No clue about macOS, but many builds seem to have this in `buildInputs` conditionally on being Darwin).
