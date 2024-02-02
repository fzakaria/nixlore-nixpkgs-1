From: "willruggiano" <willruggiano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.20.8 -> 0.20.9
Date: Fri, 02 Feb 2024 22:19:31 +0000
Message-ID: <284045.c1924784555@nixpkgs.nixlore.dev>
In-Reply-To: <284045@nixpkgs.nixlore.dev>
References: <284045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284045#issuecomment-1924784555
X-GitHub-Login: willruggiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason for not doing `cargoLock.lockFile = "${src}/Cargo.lock";`, rather than copying the entire Cargo.lock file into nixpkgs? Just curious because I typically do that in my personal flakes.
