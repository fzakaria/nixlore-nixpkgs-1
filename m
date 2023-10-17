From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: `phpDrv` in `nativeBuildInputs`
Date: Tue, 17 Oct 2023 10:39:23 +0000
Message-ID: <261595.c1766147391@nixpkgs.nixlore.dev>
In-Reply-To: <261595@nixpkgs.nixlore.dev>
References: <261595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261595#issuecomment-1766147391
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading [Nixpkgs Manual / Standard Environment / The Standard Environment / Specifying Dependencies](https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-overview) once more, I now think that `phpDrv` should be included in *both* `nativeBuildInputs` and `buildInputs`. @drupol please also read that and tell me whether you agree. If you do, I'll not *move* `phpDrv`, but just add it to `nativeBuildInputs`.

Another alternative would be to set `nativeInstallCheckInputs = [ phpDrv ];` (my original motivation was to run tests during the build).
