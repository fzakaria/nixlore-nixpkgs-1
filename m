From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Properly build nixos-containers when nixpkgs.hostPlatform isn't set
Date: Thu, 04 Jul 2024 16:13:42 +0000
Message-ID: <272106.c2209298962@nixpkgs.nixlore.dev>
In-Reply-To: <272106@nixpkgs.nixlore.dev>
References: <272106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272106#issuecomment-2209298962
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This issue is caused by passing `pkgs` to nixosSystem, which breaks all `nixpkgs.*` options without error. Therefore this PR does would notsolve the issues stemming from this anti-pattern.~~

~~The correct solution would be to officially discourage passing `pkgs` to `nixosSystem`.~~

Edit: I was distracted by the `pkgs` passed to `nixosSystem` in the reproducible example. This PR fixes the issue.
