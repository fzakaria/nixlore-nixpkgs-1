From: "Rosalie241" <Rosalie241@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmg: 0.6.7 -> 0.7.5
Date: Mon, 17 Feb 2025 17:47:01 +0000
Message-ID: <380614.c2663780149@nixpkgs.nixlore.dev>
In-Reply-To: <380614@nixpkgs.nixlore.dev>
References: <380614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380614#issuecomment-2663780149
X-GitHub-Login: Rosalie241
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do want to note the `RMG_WAYLAND` variable has been renamed to `RMG_ALLOW_WAYLAND`, I mentioned it in the release notes of v0.7.3: https://github.com/Rosalie241/RMG/releases/tag/v0.7.3

Sadly the wayland experience still has issues, many of which depend on the compositor, so I cannot default to wayland yet.
