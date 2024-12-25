From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrcget: 0.5.0 -> 0.9.0
Date: Wed, 25 Dec 2024 18:38:07 +0000
Message-ID: <368164.c2561973214@nixpkgs.nixlore.dev>
In-Reply-To: <368164@nixpkgs.nixlore.dev>
References: <368164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368164#issuecomment-2561973214
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure! I've opted to use `nix-update-script` instead of `gitUpdater` as the former also updates the `cargoHash`, but they both don't update the frontend's `npmDepsHash`. Don't know if there is a simple solution to make that work aside from writing a custom update script.
