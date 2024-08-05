From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nix 2.24.1; nixVersions.latest: 2.23.3 -> 2.24.1
Date: Mon, 05 Aug 2024 16:00:20 +0000
Message-ID: <331720.r2219375566@nixpkgs.nixlore.dev>
In-Reply-To: <331720@nixpkgs.nixlore.dev>
References: <331720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331720#pullrequestreview-2219375566
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 331720` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nil

  5 packages built:

- nixVersions.latest (nixVersions.nix_2_24)
- nixVersions.latest.debug (nixVersions.nix_2_24.debug)
- nixVersions.latest.dev (nixVersions.nix_2_24.dev)
- nixVersions.latest.doc (nixVersions.nix_2_24.doc)
- nixVersions.latest.man (nixVersions.nix_2_24.man)

`nil` was previously pinged; this PR could update that dependency to pin 2.23 instead of using `nixVersions.latest`.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
