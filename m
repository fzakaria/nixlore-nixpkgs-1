From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juce: enable extras (includes Projucer)
Date: Mon, 30 Dec 2024 23:10:28 +0000
Message-ID: <288898.c2565997151@nixpkgs.nixlore.dev>
In-Reply-To: <288898@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898#issuecomment-2565997151
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mrmaxmeier Have you seen what the BespokeSynth package does to solve this? It looks like it's similar to what you're doing, but might be cleaner since it solves the problem earlier on in the build process.

https://github.com/NixOS/nixpkgs/blob/3ffbbdbac0566a0977da3d2657b89cbcfe9a173b/pkgs/applications/audio/bespokesynth/default.nix#L151-L161
