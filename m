From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.semchunk: 3.1.3 -> 3.2.1
Date: Sun, 30 Mar 2025 22:33:29 +0000
Message-ID: <394458.c2764778390@nixpkgs.nixlore.dev>
In-Reply-To: <394458@nixpkgs.nixlore.dev>
References: <394458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394458#issuecomment-2764778390
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`docling` failures are due to `pytorch` not built with `distributed` module. I don't think this is related to this version bump. As can be seen in hydra: https://hydra.nixos.org/build/293775032/nixlog/1
