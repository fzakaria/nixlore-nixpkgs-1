From: "florian-sanders-cc" <florian-sanders-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clever-tools: init at 3.7.0
Date: Sun, 16 Jun 2024 17:47:30 +0000
Message-ID: <319818.rc1641930385@nixpkgs.nixlore.dev>
In-Reply-To: <319818.rc1641594299@nixpkgs.nixlore.dev>
References: <319818@nixpkgs.nixlore.dev> <319818.rc1641594299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319818#discussion_r1641930385
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix

Alright I see, I'll discuss it with the CLI team, we may be able to remove it from the source since it's probably not used by anyone and very legacy.

Anyway, even if we do remove these from source, it won't be included within this version so it would be great if we could merge it as it is now.
