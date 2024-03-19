From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Tue, 19 Mar 2024 20:48:47 +0000
Message-ID: <264126.c2008102761@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2008102761
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/commit/d364c8370393ff7923c4510eb7df102c28ff084f: What's the policy for deletion of packages? As far as I can tell Sage is the only user of FlintQS, but presumably we need to deprecate it instead of deleting it outright.

you are supposed to add a line in pkgs/top-level/aliases.nix I think.
