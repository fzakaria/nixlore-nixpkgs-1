From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.blink-cmp: errors on startup
Date: Sun, 02 Mar 2025 15:51:58 +0000
Message-ID: <386404.c2692791093@nixpkgs.nixlore.dev>
In-Reply-To: <386404@nixpkgs.nixlore.dev>
References: <386404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386404#issuecomment-2692791093
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to the nix store beign read-only.
Also it's just a warning.
