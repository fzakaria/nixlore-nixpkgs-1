From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.cyber-toolnix: add module
Date: Sun, 29 Sep 2024 17:13:50 +0000
Message-ID: <345300.c2381431113@nixpkgs.nixlore.dev>
In-Reply-To: <345300@nixpkgs.nixlore.dev>
References: <345300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345300#issuecomment-2381431113
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any precedent for using `nixos` modules for what is essentially a package collection (similar to what Debian calls a 'metapackage')? (Versus, say, a standalone repo/flake which just provides the attrset of package lists supplied by this module?)
