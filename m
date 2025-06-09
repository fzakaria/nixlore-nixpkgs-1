From: "highjeans" <highjeans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inngest: init at 1.11.13
Date: Mon, 09 Jun 2025 19:05:56 +0000
Message-ID: <414522.c2956702110@nixpkgs.nixlore.dev>
In-Reply-To: <414522@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522#issuecomment-2956702110
X-GitHub-Login: highjeans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just an FYI, inngest just got an update to 1.6.4, should I update the package.nix file to use this new version or should I levae it as it is right now since the update script works as it should? I ran an upgrade from 1.5.12 to 1.6.3 so that I can check that the hash for `pnpmDeps` and the hash for `src`  both get updated correctly, and it updated both correctly.
