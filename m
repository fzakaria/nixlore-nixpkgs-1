From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] qt6.qtdeclarative: fix code-signing on Darwin
Date: Sat, 26 Apr 2025 15:41:56 +0000
Message-ID: <401989.c2832326746@nixpkgs.nixlore.dev>
In-Reply-To: <401989@nixpkgs.nixlore.dev>
References: <401989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401989#issuecomment-2832326746
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix fmt job failed, and thus is now failing in every PR to release-24.11. Fixed in #402065.
