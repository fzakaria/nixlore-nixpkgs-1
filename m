From: "talex5" <talex5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: videos stall after a couple of frames on NixOS 25.05
Date: Sun, 11 Jan 2026 10:54:05 +0000
Message-ID: <409093.c3734396928@nixpkgs.nixlore.dev>
In-Reply-To: <409093@nixpkgs.nixlore.dev>
References: <409093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409093#issuecomment-3734396928
X-GitHub-Login: talex5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uninstalling xdg-desktop-portal fixed the problem for me (`xdg.portal.enable = lib.mkForce false`).
