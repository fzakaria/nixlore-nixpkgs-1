From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcipy: init at 0.6.0
Date: Sun, 10 Nov 2024 13:59:12 +0000
Message-ID: <341906.r2425769302@nixpkgs.nixlore.dev>
In-Reply-To: <341906@nixpkgs.nixlore.dev>
References: <341906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341906#pullrequestreview-2425769302
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tests fail on aarch64-linux
```
tests/test_aperture.py ................................................. [ 13%]
.............s.s..............                                           [ 21%]
tests/test_atmosphere.py .s.s.s.s......                                  [ 25%]
tests/test_config.py .                                                   [ 26%]
tests/test_coronagraphy.py ........Fatal Python error: Aborted
```
Please mark as broken or fix
