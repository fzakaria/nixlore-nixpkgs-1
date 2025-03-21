From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.mu4e: patch in mu binary
Date: Fri, 21 Mar 2025 14:49:40 +0000
Message-ID: <391791.c2743593877@nixpkgs.nixlore.dev>
In-Reply-To: <391791@nixpkgs.nixlore.dev>
References: <391791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391791#issuecomment-2743593877
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this work in NixOS too? I am installing emacs via `emacs.pkgs.withPackages(epkgs: [ epkgs.mu4e ... ])` and mu as a separate entry in `environment.systemPackages` and I am try to get rid of the latter.
