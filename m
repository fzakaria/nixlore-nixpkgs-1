From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] miniserve: 0.28.0 -> 0.29.0, modernize, adopt
Date: Thu, 05 Jun 2025 07:10:10 +0000
Message-ID: <412193.c2943018010@nixpkgs.nixlore.dev>
In-Reply-To: <412193@nixpkgs.nixlore.dev>
References: <412193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412193#issuecomment-2943018010
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds The build only succeeds on Darwin if the sandbox is disabled (which is the default on non-Linux systems). See my nixpkgs-review run above and the ofborg logs for `aarch64-linux` (before the force push to resolve the merge conflicts).
