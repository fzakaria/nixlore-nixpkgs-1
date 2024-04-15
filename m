From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: unpin cryptography, nitrokey-app2: 2.1.5 -> 2.2.2, fix qt somewhat
Date: Mon, 15 Apr 2024 19:33:32 +0000
Message-ID: <304110.r2002000448@nixpkgs.nixlore.dev>
In-Reply-To: <304110@nixpkgs.nixlore.dev>
References: <304110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304110#pullrequestreview-2002000448
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 304110` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- nitrokey-app2
- nitrokey-app2.dist
- pynitrokey
- pynitrokey.dist

Changes in principle look ok to me, although it seems some GUI elements (buttons?) in the left panel are not displayed. But in principle the application runs and I can access NK3 features.

The first commit's subject line is a bit long. Not sure if that's relevant.
