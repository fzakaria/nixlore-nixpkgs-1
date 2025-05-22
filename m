From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-rs: Cannot find Git revision
Date: Thu, 22 May 2025 07:49:01 +0000
Message-ID: <390652.c2900246957@nixpkgs.nixlore.dev>
In-Reply-To: <390652@nixpkgs.nixlore.dev>
References: <390652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390652#issuecomment-2900246957
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoever gets this error with `git not found`, add git to the PATH (e.g `nix-shell -p git`) and it will work.
