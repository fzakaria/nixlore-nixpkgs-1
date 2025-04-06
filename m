From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove CUDA 11?
Date: Sun, 06 Apr 2025 20:01:12 +0000
Message-ID: <396522.c2781618898@nixpkgs.nixlore.dev>
In-Reply-To: <396522@nixpkgs.nixlore.dev>
References: <396522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396522#issuecomment-2781618898
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warning was added in #342112 with the understanding that the required GCC releases would be unavailable.

@emilazy is it still the plan to drop GCC releases prior to 12? My understanding was that decision was based on GCC 15 being available — does it look like GCC 11 lives a bit longer?
