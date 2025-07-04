From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_lowdown_1.3.2_=E2=86=92_2.0.2?=
Date: Fri, 04 Jul 2025 08:28:10 +0000
Message-ID: <422280.c3034965846@nixpkgs.nixlore.dev>
In-Reply-To: <422280@nixpkgs.nixlore.dev>
References: <422280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422280#issuecomment-3034965846
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I remember this was blocked on the library consumers of lowdown (Nix, Lix). I've started writing a patch for Lix at some point, but never finished it (it's not complicated, just needs to be wired up so that it works with older versions of lowdown as well, ideally).
