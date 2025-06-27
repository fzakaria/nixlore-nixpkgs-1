From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] voicevox: 0.23.0 -> 0.24.1; voicevox-engine: 0.23.0 -> 0.24.0; voicevox-core: 0.15.7 -> 0.15.8; python313Packages.kanalizer: init at 0.1.1
Date: Fri, 27 Jun 2025 10:46:09 +0000
Message-ID: <420296.c3012567952@nixpkgs.nixlore.dev>
In-Reply-To: <420296@nixpkgs.nixlore.dev>
References: <420296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420296#issuecomment-3012567952
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improved some of the patches:
the pnpm unlock patch was removed in favor of a `jq` + `sponge` call. This is better, since I don't have to update the patch every time the surrounding code changes a little bit.
The `dart-sass` substitution used to use the resolved path, now it just uses the dart-sass from the PATH.
