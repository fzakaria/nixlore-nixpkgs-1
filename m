From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youplot: init at 0.4.5
Date: Mon, 22 Jan 2024 22:20:27 +0000
Message-ID: <282952.rc1462488810@nixpkgs.nixlore.dev>
In-Reply-To: <282952.rc1462182496@nixpkgs.nixlore.dev>
References: <282952@nixpkgs.nixlore.dev> <282952.rc1462182496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282952#discussion_r1462488810
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/youplot/default.nix b/pkgs/tools/graphics/youplot/default.nix

Hmm, also for me now — I wonder if it was because changes weren't fully committed locally. Things were working via `nix-build` but not `nix run`. Thanks.
