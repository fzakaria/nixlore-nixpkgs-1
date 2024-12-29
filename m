From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcef: install more of the prebuilt binaries into the output
Date: Sun, 29 Dec 2024 17:37:23 +0000
Message-ID: <367131.c2564793121@nixpkgs.nixlore.dev>
In-Reply-To: <367131@nixpkgs.nixlore.dev>
References: <367131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367131#issuecomment-2564793121
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz I have a PR that switches 30.2.3 to the new build system, which seems to work, and building 31 seems to work fine too.

My actual goal is that I'm actually trying to get the AJA plugin to work, and the old-build-system cmake finder to libajantv2 is... very bad, and not worth fixing if it's going away soon anyway.
