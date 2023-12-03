From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't depend on ffmpeg-full
Date: Sun, 03 Dec 2023 13:40:53 +0000
Message-ID: <271863.c1837484140@nixpkgs.nixlore.dev>
In-Reply-To: <271863@nixpkgs.nixlore.dev>
References: <271863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271863#issuecomment-1837484140
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`corrscope`: Uses `ffplay` for export preview, which depends on `withFullDeps`.

https://github.com/NixOS/nixpkgs/blob/e2c4c9eafd27af8e5c5e4706834368eda9235470/pkgs/development/libraries/ffmpeg/generic.nix#L131
