From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nixos/stash: fix mutableSettings logic
Date: Sun, 01 Jun 2025 22:54:11 +0000
Message-ID: <412800.c2928052163@nixpkgs.nixlore.dev>
In-Reply-To: <412800@nixpkgs.nixlore.dev>
References: <412800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412800#issuecomment-2928052163
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with https://github.com/NixOS/nixpkgs/pull/412802 merged the test should eval

@ofborg test stash
