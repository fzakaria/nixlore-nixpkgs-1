From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.lualine-nvim: init
Date: Fri, 28 Feb 2025 10:50:32 +0000
Message-ID: <382668.c2690333202@nixpkgs.nixlore.dev>
In-Reply-To: <382668@nixpkgs.nixlore.dev>
References: <382668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382668#issuecomment-2690333202
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I commented because I had to hunt for why my config started including it (I want to show that it's not just a one person issue). I tried using an overlay to get rid of it while waiting for the next update in nixpkgs, but it fails during the `installPhase` with LuaRocks unfortunately.

I can configure `oil.nvim` to not use icons for now, so that's okay.
