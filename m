From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Fri, 04 Apr 2025 17:45:54 +0000
Message-ID: <375330.c2779400095@nixpkgs.nixlore.dev>
In-Reply-To: <375330@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#issuecomment-2779400095
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like #381065 was supposed to work around this, but `maintainers/scripts/rebuild-amount.sh` has been broken for a few months now with the infinite recursion error mentioned here.

Is there a real fix anywhere in sight? I'd really like to use the rebuild-amount script again.
