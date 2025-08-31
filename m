From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: <nix + flake newbie> `prettier` cannot find a plugin installed
Date: Sun, 31 Aug 2025 00:50:04 +0000
Message-ID: <341798.c3239638844@nixpkgs.nixlore.dev>
In-Reply-To: <341798@nixpkgs.nixlore.dev>
References: <341798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341798#issuecomment-3239638844
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benj9000 that `--add-flags` trick was exactly what was needed for me to get all, but Nginx, plugins _mostly_ working!

If either you or @yatesco has the time/energy, then I'd much appreciate a bit of help in getting [prettier-with-plugins](https://github.com/nix-utilities/prettier-with-plugins) to a state that we can maybe jointly submit as a PR here.
