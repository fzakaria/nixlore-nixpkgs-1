From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.3.3 -> 3.3.4
Date: Thu, 03 Apr 2025 10:21:32 +0000
Message-ID: <386574.c2775248460@nixpkgs.nixlore.dev>
In-Reply-To: <386574@nixpkgs.nixlore.dev>
References: <386574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386574#issuecomment-2775248460
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get auto updates you need to add `passthru.updateScript = nix-update-script { };` :)
