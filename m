From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: run upgrade_channels with sudo
Date: Sun, 13 Jul 2025 18:54:47 +0000
Message-ID: <424802.c3067242271@nixpkgs.nixlore.dev>
In-Reply-To: <424802@nixpkgs.nixlore.dev>
References: <424802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424802#issuecomment-3067242271
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a good change. Since flakes vs channels is a forever limbo discussion, I don't think there's a need to outright deprecate this feature just yet. This is definitely a good way to handle it without any weird silent behaviors.
