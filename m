From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell.nix: remove nixpkgs-review
Date: Wed, 22 Jan 2025 14:38:11 +0000
Message-ID: <373945.c2607422017@nixpkgs.nixlore.dev>
In-Reply-To: <373945@nixpkgs.nixlore.dev>
References: <373945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373945#issuecomment-2607422017
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we update the pin for CI instead, so that it encompasses dc208d295209 (nixpkgs-review: 3.0.0 -> 3.0.1)?

Have there been breaking changes on the nixfmt-rfc-style that would prevent that? I don't see any, based on commits to `pkgs/by-name/ni/nixfmt-rfc-style/`.
