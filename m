From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: manage "needs: reviewer" label
Date: Fri, 04 Jul 2025 15:22:33 +0000
Message-ID: <422069.c3036681032@nixpkgs.nixlore.dev>
In-Reply-To: <422069@nixpkgs.nixlore.dev>
References: <422069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422069#issuecomment-3036681032
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a feeling we will end up with quite a high number, if we already have 100 now. At first, this is probably most useful for us as the CI team, to get an idea which parts of nixpkgs most need better maintainer pings.

For example, many nixos related changes will probably be on the list immediately, because we don't have pings there.

On the other side, all package additions will also be.

Those two will probably make up the biggest chunk.
