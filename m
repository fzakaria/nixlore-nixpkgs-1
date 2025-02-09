From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_23: 1.23.5 -> 1.23.6
Date: Sun, 09 Feb 2025 12:04:13 +0000
Message-ID: <379420.c2646199077@nixpkgs.nixlore.dev>
In-Reply-To: <379420@nixpkgs.nixlore.dev>
References: <379420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379420#issuecomment-2646199077
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this is a security fix, and people use the nix go package for developing non-nixpkgs applications, I don't think this fix should take the long route through staging.
It should probably also be labeled with `security`

cc @mweinelt  for the security team
