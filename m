From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.8.4
Date: Tue, 09 Jul 2024 22:44:50 +0000
Message-ID: <302137.c2218856277@nixpkgs.nixlore.dev>
In-Reply-To: <302137@nixpkgs.nixlore.dev>
References: <302137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302137#issuecomment-2218856277
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is helpful, but the [latest Hydra build](https://hydra.nixos.org/build/264897721) (for NixOS 24.05) has also failed during the tests, which at least gives some build logs. Maybe there is a way to make the tests more robust or skip some flaky ones? I came across this issue as I noticed my laptop was heating up, compiling GDAL instead of pulling it from the binary cache.
