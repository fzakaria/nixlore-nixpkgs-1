From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typos-lsp: init at 0.1.12
Date: Fri, 16 Feb 2024 04:46:03 +0000
Message-ID: <289022.rc1491951621@nixpkgs.nixlore.dev>
In-Reply-To: <289022.rc1491117805@nixpkgs.nixlore.dev>
References: <289022@nixpkgs.nixlore.dev> <289022.rc1491117805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289022#discussion_r1491951621
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typos-lsp/package.nix b/pkgs/by-name/ty/typos-lsp/package.nix

Note that there's no standard nix formatter in Nixpkgs yet, see [RFC 166](https://github.com/NixOS/rfcs/pull/166) for updates (and it's neither alejandra nor nixpkgs-fmt nor the standard nixfmt!).
