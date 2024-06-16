From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: Allow overriding dependencies
Date: Sun, 16 Jun 2024 16:18:25 +0000
Message-ID: <320261.c2171757673@nixpkgs.nixlore.dev>
In-Reply-To: <320261@nixpkgs.nixlore.dev>
References: <320261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320261#issuecomment-2171757673
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK. Are you happy if I add `, ...` to this patch? That way it would be possible to override other things in the future should they be added, and the top level documents the arguments to all llvmPackages as they are today, at least.

~this makes sense to me as we don't have to manually adjust the top level arguments when the subpackages change. i'm not sure what the possible downsides are.~
adding the top level `...` and then the top level arguments can just include what is needed in the top-level `default.nix`
