From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-udev-rules: 2021-09-10 -> 2024-02-12
Date: Wed, 15 May 2024 11:21:20 +0000
Message-ID: <311899.c2112259207@nixpkgs.nixlore.dev>
In-Reply-To: <311899@nixpkgs.nixlore.dev>
References: <311899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311899#issuecomment-2112259207
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Im not sure if this needs backporting or not, so i will trust more experienced people with that decision, but i can confirm that on the current version of Ledger Live Desktop, the old udev rules are not working, so if the versions in stable are similar or the same, this should be backported as well.

Looking at the diff of the upstream repo, it seems like they refactored the rules but it seems like all devices should still work just as before.
https://github.com/LedgerHQ/udev-rules/compare/2776324af6df36c2af4d2e8e92a1c98c281117c9..f474382e370c9fa2a2207e6e675b9b364441aed7

I'd say this is a good candidate for backporting :D
