From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: add `--verbose` to build flags
Date: Sat, 01 Jun 2024 14:28:26 +0000
Message-ID: <312954.c2143468066@nixpkgs.nixlore.dev>
In-Reply-To: <312954@nixpkgs.nixlore.dev>
References: <312954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312954#issuecomment-2143468066
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that I did not catch: Meson and Cmake take over Ninja's phases. So they should also set the verboseness of  Ninja.
