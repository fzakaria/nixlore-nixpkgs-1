From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: ensure `strictDeps = true`
Date: Mon, 08 Jan 2024 19:25:11 +0000
Message-ID: <279658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279658
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among other confusing corners of Nixpkgs is that `strictDeps` attribute.

I believe we should set it to true always when possible and explain why it needed to be set as false.

However I have few to no experience on Nixpkgs internals.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279658
