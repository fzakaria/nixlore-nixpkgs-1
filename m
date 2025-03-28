From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gpsd (socket path)
Date: Fri, 28 Mar 2025 13:06:06 +0000
Message-ID: <393480.c2761313427@nixpkgs.nixlore.dev>
In-Reply-To: <393480@nixpkgs.nixlore.dev>
References: <393480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393480#issuecomment-2761313427
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @raboof so I started investigating this but when I run the command to build (`nix-build '<nixpkgs>' -A gpsd && nix-build '<nixpkgs>' -A gpsd --check --keep-failed`), it succeed and there are no errors in the logs similar to the one described above.

Does that mean this is reproducible?
