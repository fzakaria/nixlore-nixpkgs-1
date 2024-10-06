From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: MTPLAYER
Date: Sun, 06 Oct 2024 16:26:42 +0000
Message-ID: <331844.c2395498076@nixpkgs.nixlore.dev>
In-Reply-To: <331844@nixpkgs.nixlore.dev>
References: <331844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331844#issuecomment-2395498076
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I have a basic derivation packaging the binary JAR: https://github.com/dschrempf/nur-packages/blob/master/pkgs/media/mtplayer/default.nix.

You can try it out using `nix run github:dschrempf/nur-packages#mtplayer`.

I did not manage to build the package from source (see commented code in the script).
