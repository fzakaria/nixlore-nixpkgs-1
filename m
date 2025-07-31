From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vieb: drop
Date: Thu, 31 Jul 2025 17:22:28 +0000
Message-ID: <419916.c3140772559@nixpkgs.nixlore.dev>
In-Reply-To: <419916@nixpkgs.nixlore.dev>
References: <419916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419916#issuecomment-3140772559
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concerns here proved somewhat prophetic. An RCE has been found in vieb <=12.3.0, fixed in 12.4.0.

Since this PR was not backported, nixpkgs stable is still vulnerable, so I made an update PR on release-25.05 [here](https://github.com/NixOS/nixpkgs/pull/429899).
