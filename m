From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/acme: do not eat Let's Encrypt's request limits if misconfigured on first try
Date: Tue, 07 Nov 2023 22:34:33 +0000
Message-ID: <266155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266155
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @osnyx for review, as you fixed a related issue recently :)

Exactly zero testing performed locally, considering I'm currently banned from Let's Encrypt and it's like the fifth time I think "I'll submit a PR after I add my next certificate" and then forget about it. Ofborg should be a good enough test anyway.

@ofborg build nixosTests.acme

---
GitHub: https://github.com/NixOS/nixpkgs/pull/266155
base-commit: f7ac3fbf4eef7565d95803ae6be0fd7d19be1dfb
