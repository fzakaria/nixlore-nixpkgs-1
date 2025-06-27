From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cargo: Add cargo-wrapper for adding cargo subcommands to Cargo's environment
Date: Fri, 27 Jun 2025 22:24:46 +0000
Message-ID: <419668.c3014494157@nixpkgs.nixlore.dev>
In-Reply-To: <419668@nixpkgs.nixlore.dev>
References: <419668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419668#issuecomment-3014494157
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel this makes the touched packages less readable and I’d rather see fewer wrappers than more. All of our build tools tend to call out to other tools in the build environment, as build tools do, and pinning the whole tree recursively for each build tool would be undesirable.
