From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: turn into wrapper around meteorjson
Date: Fri, 11 Dec 2026 02:57:24 +0000
Message-ID: <600461.c7608182054@nixpkgs.nixlore.dev>
In-Reply-To: <600461@nixpkgs.nixlore.dev>
References: <600461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600461#issuecomment-7608182054
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211025724.ylXW8iyKi0vjxZ6uOyUdUGKeguYCgLq77sy4518yfqQ@z>

If you make `meteorjson` expose `orjson`, make sure that e.g. `mashumaro`'s tests pass - it does some funky eval stuff.
