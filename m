From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fprintd: skip PAM related checks as they are timing out
Date: Fri, 29 Mar 2024 16:20:06 +0000
Message-ID: <298491.c2027443754@nixpkgs.nixlore.dev>
In-Reply-To: <298491@nixpkgs.nixlore.dev>
References: <298491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298491#issuecomment-2027443754
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@x418 coud you try just building the fprintd `nix-build ./nixpkgs -A fprintd` and then if it is successful, try your flake rebuild as normally?
