From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: allow for jobservers across multiple nix builds
Date: Mon, 27 May 2024 19:06:39 +0000
Message-ID: <314888.c2133948812@nixpkgs.nixlore.dev>
In-Reply-To: <314888@nixpkgs.nixlore.dev>
References: <314888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314888#issuecomment-2133948812
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo apparently no longer accepts jobserver fds that aren't pipes. that's somewhat problematic.
