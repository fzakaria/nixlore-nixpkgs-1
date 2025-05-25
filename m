From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 08:21:11 +0000
Message-ID: <385143.c2907686276@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2907686276
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first time a package breaks, you have to rollback your channel, add the desync, and then attempt the upgrade again.

One thought I had was to introduce a script that'd automatically walk back the previous channel versions until it finds one that builds fine, and would use it. It's the way I've been doing manually, but I ended up deciding against it, to avoid even more complexity. Would such a tool make this PR more palatable to you?
