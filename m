From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: ignores uncomitted changes - different behavior from non-ng
Date: Thu, 10 Jul 2025 11:33:46 +0000
Message-ID: <424014.c3057071426@nixpkgs.nixlore.dev>
In-Reply-To: <424014@nixpkgs.nixlore.dev>
References: <424014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424014#issuecomment-3057071426
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can make syntax-errors in the nix-configuration, and rebuild-ng still ignores them as long as they're not committet. I get no errors.

Are you sure you're pointing nixos-rebuild to the correct directory? Using `--debug` may help you here.
