From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7-full: Enable xev{d,e} on Darwin systems
Date: Wed, 31 Jul 2024 22:25:10 +0000
Message-ID: <328428.c2261560849@nixpkgs.nixlore.dev>
In-Reply-To: <328428@nixpkgs.nixlore.dev>
References: <328428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328428#issuecomment-2261560849
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m genuinely curious as to how such fine‐grained configurability has proven helpful! The level of granularity for every single codec, which libraries to build, and whether to copy some `.txt` documentation seem far more than I can ever imagine finding use for, and combined with all the logic to try and ensure a sensible configuration they make the otherwise fairly pedestrian derivation *much* more intimidating to me, but you’ve been maintaining FFmpeg a lot longer than I have.

(Also we should probably just merge this.)
