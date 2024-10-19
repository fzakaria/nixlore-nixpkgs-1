From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/suricata: Fix module and add to module-list
Date: Sat, 19 Oct 2024 18:37:39 +0000
Message-ID: <349826.c2424133221@nixpkgs.nixlore.dev>
In-Reply-To: <349826@nixpkgs.nixlore.dev>
References: <349826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349826#issuecomment-2424133221
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit "[nixos/suricata: add module to modules-list](https://github.com/NixOS/nixpkgs/pull/349826/commits/83c2bc9c00f32b1442a78bc58b052dee7dcb091a)" is now doing a lot more. I suggest to break this PR down into these commits:

1. Fix module
2. Add module to module-list.nix
3. Remove now unneeded module in nixosTests
