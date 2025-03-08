From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PACKAGENAME: nix-functional-tests-3.0.0.drv failed
Date: Sat, 08 Mar 2025 19:53:56 +0000
Message-ID: <387609.c2708466682@nixpkgs.nixlore.dev>
In-Reply-To: <387609@nixpkgs.nixlore.dev>
References: <387609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387609#issuecomment-2708466682
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These errors are related to Nix the language, not Nixpkgs. It also looks like you're using Determinate Nix, so the build failure you're encountering is actually in downstream Determinate Nix. So this doesn't look like a Nixpkgs issue to me. 

I'd report this to Determinate Nix first.
