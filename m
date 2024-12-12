From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] waydroid: 1.4.2 -> 1.4.3; add update script, move to by-name, format, and other cleanup
Date: Thu, 12 Dec 2024 13:39:29 +0000
Message-ID: <346270.c2538969833@nixpkgs.nixlore.dev>
In-Reply-To: <346270@nixpkgs.nixlore.dev>
References: <346270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346270#issuecomment-2538969833
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically $XDG_RUNTIME_DIR works but /run/xdg doesn't work. I'll revert that commit for now so that waydroid in nixpkgs works.
