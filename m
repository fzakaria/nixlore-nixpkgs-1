From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terramate-bin: init at 0.8.3
Date: Mon, 04 Mar 2024 16:54:25 +0000
Message-ID: <293256.c1977040433@nixpkgs.nixlore.dev>
In-Reply-To: <293256@nixpkgs.nixlore.dev>
References: <293256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293256#issuecomment-1977040433
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which benefits has packaging the prebuilt binary as an extra nixpkg instead of using the the existing terramate nixpkg with the nix binary cache? I would suggest to update the existing nixpkg for terramate to 0.4.6 instead of adding this new package.
