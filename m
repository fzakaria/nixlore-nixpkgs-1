From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acr: 2.1.2 -> 2.1.4
Date: Wed, 22 May 2024 16:30:46 +0000
Message-ID: <311210.c2125240722@nixpkgs.nixlore.dev>
In-Reply-To: <311210@nixpkgs.nixlore.dev>
References: <311210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311210#issuecomment-2125240722
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer 

Explaining the minutenesses the best I can:

1. Ryanbot is not smart enough to verify if the package it is updating is already being worked on by another person or bot in another PR. It just verifies if the package is not up-to-date and creates a PR changing version and hashes, ignoring everything else.
2. If someone closes a PR made by Ryanbot, and if no one merges another PR updating the package Ryanbot tried to update, then Ryanbot will just recreate another updating PR. Again, Ryanbot is not smart enough to verify if the package it is updating is already being worked on by another person or bot in another PR.
4. Ryanbot ignores everything besides the outdated version in the Nix file. Therefore, it will ignore any open PRs, whether older or newer.

Given what was written above, it is/was a common practice to mark the Ryanbot PRs as draft, so that they can be somewhat ignored.

However, only people with commit rights can mark other people's PRs as draft.

Since I have no commit rights, I am unable to mark Ryanbot's PRs as draft.

The best I can do is to write a message notifying that I am dealing with the package in another PR.
