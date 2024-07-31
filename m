From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7-full: Enable xev{d,e} on Darwin systems
Date: Wed, 31 Jul 2024 22:47:29 +0000
Message-ID: <328428.c2261590599@nixpkgs.nixlore.dev>
In-Reply-To: <328428@nixpkgs.nixlore.dev>
References: <328428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328428#issuecomment-2261590599
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yeah, I’m not proposing we get rid of `-headless` or `-full`, or even the licensing flags (`withGPL = false;` or `withUnfree = true;` would get you FDK AAC, for instance).  Just, like, almost everything else? Who is setting `withSwScaleAlpha = false;` and can we really support them better than an `.overrideAttrs`/patched derivation would? :)
