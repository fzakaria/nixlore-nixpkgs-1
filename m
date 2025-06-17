From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{kokoro, misaki}: init at 0-unstable-2025-06-16
Date: Tue, 17 Jun 2025 02:51:25 +0000
Message-ID: <417378.c2978755333@nixpkgs.nixlore.dev>
In-Reply-To: <417378@nixpkgs.nixlore.dev>
References: <417378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417378#issuecomment-2978755333
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kokoro works for me when running in a nix-shell with
```
NIX_PATH=.. nix-shell -p python3Packages.torch -p python3Packages.ipython -p python3Packages.kokoro -p python3Packages.spacy-models.en_core_web_sm -p python3Packages.soundfile
```
eg running the [kokoro README usage example](https://github.com/hexgrad/kokoro?tab=readme-ov-file#usage) in this shell works.
