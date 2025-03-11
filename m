From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frp: support multiple instances
Date: Tue, 11 Mar 2025 07:42:12 +0000
Message-ID: <386406.c2713007097@nixpkgs.nixlore.dev>
In-Reply-To: <386406@nixpkgs.nixlore.dev>
References: <386406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386406#issuecomment-2713007097
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that the release notes 23.11 fails to build because of the renamed options. Any idea how to fix it?

It seems that these codes are need to document breaking changes in the release notes for future Nixos versions? https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md

Also I remember that if there are breaking changes, the test modules also need to be modified and pass these tests. See this: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/frp.nix
