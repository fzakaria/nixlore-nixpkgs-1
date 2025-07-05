From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clightning: add postgresql support
Date: Sat, 05 Jul 2025 14:10:10 +0000
Message-ID: <422151.c3038985051@nixpkgs.nixlore.dev>
In-Reply-To: <422151@nixpkgs.nixlore.dev>
References: <422151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422151#issuecomment-3038985051
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the formatting is still not right. You need to run `treefmt` in `nix-shell` do fix it - see the failing CI job, there are also some instructions in the log there.
