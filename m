From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: reduce warning volume
Date: Sat, 11 May 2024 21:38:20 +0000
Message-ID: <310928.c2106037346@nixpkgs.nixlore.dev>
In-Reply-To: <310928@nixpkgs.nixlore.dev>
References: <310928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310928#issuecomment-2106037346
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proof of not changing the derivation for non-darwin builds (empty nixpkgs-review output):

Result of `nixpkgs-review pr 310928` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
