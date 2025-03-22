From: "ImLynxie" <ImLynxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport of #389509 to release 24.11
Date: Sat, 22 Mar 2025 17:26:16 +0000
Message-ID: <389756.c2745376885@nixpkgs.nixlore.dev>
In-Reply-To: <389756@nixpkgs.nixlore.dev>
References: <389756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389756#issuecomment-2745376885
X-GitHub-Login: ImLynxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do you think backporting IDE updates should not be the case?

@JuliusFreudenberger I guess primarily because of how frequently the IDE's are updated, taking into consideration how often and how many IDE's that would need to be kept track of, would most likely turn into a massive hassle, and cause many problems down the road. 

However, I may also just be overcomplicating it, and anyone who doesn't want to update to the newly added jetbrains IDE's/plugins would just have to rely on an older commit of Nixpkgs. I primarily say this because not everyone who uses jetbrains IDEs wants to always be updating to latest release of said IDE, the community is kinda stagnant in that sense xD.

However for the issue that this PR is causing, and the issues in #389208 they can simply be resolved by backporting the latest versions of Jetbrains IDE's to 24.11 or creating a new input within ones flake.nix file that references any other nixpkgs commit before this one.

But again the only real solution to this recurring problem would be to separate the update/addition logic for plugins.
