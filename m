From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2505: mention nvidia package change, add warning to Sway
Date: Tue, 07 Jan 2025 09:50:08 +0000
Message-ID: <371728.c2574845697@nixpkgs.nixlore.dev>
In-Reply-To: <371728@nixpkgs.nixlore.dev>
References: <371728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371728#issuecomment-2574845697
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must say I don't think it's smart to auto-switch to the latest drivers if Sway is enabled. Sway is also a Wayland compositor, and auto-defaulting to the latest drivers could raise potential problems, as NVIDIA is known for having problems with Wayland in its current stage. Each driver version can behave differently with Wayland compositors, and forcing users onto the latest version removes their ability to stay on known-working drivers
