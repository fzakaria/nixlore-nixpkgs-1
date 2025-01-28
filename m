From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Another call for Darwin maintainers
Date: Tue, 28 Jan 2025 15:21:33 +0000
Message-ID: <323144.c2619311352@nixpkgs.nixlore.dev>
In-Reply-To: <323144@nixpkgs.nixlore.dev>
References: <323144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323144#issuecomment-2619311352
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I'm interested. I'm relatively new to Nix world [but](https://github.com/NixOS/nixpkgs/issues?q=is%3Apr%20author%3Abooxter%20) I think I'm up to speed now to join the group.

Of note, for darwin
- fixed podman-desktop: https://github.com/NixOS/nixpkgs/pull/343648
- fixed heimdal: https://github.com/NixOS/nixpkgs/pull/348370 (kerberos tools)
- enabled Firefox and Thunderbird builds: https://github.com/NixOS/nixpkgs/pull/350384
- fixed lima with VZ framework: https://github.com/NixOS/nixpkgs/pull/355729
- fixed llama-cpp-python: https://github.com/NixOS/nixpkgs/pull/374698 (had to patch llama.cpp Metal implementation to make it pass in sandbox)

I also had some darwin contribs to home-manager and nix-darwin.

I'm using aarch64-darwin for my main desktop; and nixpkgs overall for all my development (both platforms).

Since I'm rather new to Nix world (~4 months or so) I may miss some process knowledge, but I'll try to keep up.
