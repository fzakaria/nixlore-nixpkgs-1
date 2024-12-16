From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.Perennial: init at unstable-2024-10-17
Date: Mon, 16 Dec 2024 05:43:25 +0000
Message-ID: <349328.c2544650621@nixpkgs.nixlore.dev>
In-Reply-To: <349328@nixpkgs.nixlore.dev>
References: <349328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349328#issuecomment-2544650621
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem might be that it tries to overwrite stuff in /nix/store for other packages, which is not allowed.
