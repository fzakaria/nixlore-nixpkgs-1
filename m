From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-web: init at 0.1.0
Date: Wed, 15 Nov 2023 19:23:55 +0000
Message-ID: <267674.c1813124288@nixpkgs.nixlore.dev>
In-Reply-To: <267674@nixpkgs.nixlore.dev>
References: <267674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267674#issuecomment-1813124288
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When do we use `Cargo.lock` vs `cargoHash` these days?

Cargo.lock is only for dependencies with Git as this requires the lockfile, otherwise, by default it's the hash otherwise we will explode this repository and make a lot of people angry. (see the lanzaboote PR where everyone was very angry against me at doing Cargo.lock by default.)
