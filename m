From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simulide: correct version definition
Date: Mon, 09 Dec 2024 10:38:39 +0000
Message-ID: <362667.c2527547527@nixpkgs.nixlore.dev>
In-Reply-To: <362667@nixpkgs.nixlore.dev>
References: <362667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362667#issuecomment-2527547527
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I just realized that `simulide =` was also added to `all-packages.nix`. We don't really need that, since `pkgs/by-name` takes care of that.
Will probably remove in my next simulide-related PR.
