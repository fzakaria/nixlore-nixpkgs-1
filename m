From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: fix strictDeps build
Date: Sun, 12 Jan 2025 20:31:50 +0000
Message-ID: <373209.c2585906505@nixpkgs.nixlore.dev>
In-Reply-To: <373209@nixpkgs.nixlore.dev>
References: <373209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373209#issuecomment-2585906505
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't anything in `buildInputs` automatically also available wherever `nativeBuildInputs` would be anyway?

As for cross compilation, it isn't something I've tested upstream yet. I had reports (from Void packagers?) that they had it working with a patch that I added a couple of versions back, but I haven't actually done any cross building myself yet. It's certainly something I'd *like* to see working.
