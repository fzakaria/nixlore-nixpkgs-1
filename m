From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: run shellcheck and shfmt on shell scripts
Date: Sun, 10 Nov 2024 18:43:52 +0000
Message-ID: <353490.c2466842171@nixpkgs.nixlore.dev>
In-Reply-To: <353490@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490#issuecomment-2466842171
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shell is really error‐prone and problems caused by Bash foot‐guns in Nixpkgs code are not uncommon; especially for `stdenv` code and hooks it’s pretty important to have it checked given the state of the language we have to use. It’s the same checks that are applied with `writeShellApplication`.
