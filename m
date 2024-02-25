From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fairseq: fix build
Date: Sun, 25 Feb 2024 02:00:30 +0000
Message-ID: <291227.c1962786304@nixpkgs.nixlore.dev>
In-Reply-To: <291227@nixpkgs.nixlore.dev>
References: <291227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291227#issuecomment-1962786304
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
platform linux -- Python 3.11.8, pytest-7.4.4, pluggy-1.4.0
rootdir: /build/source
plugins: hypothesis-6.91.0, hydra-core-1.3.2
collected 452 items / 152 deselected / 300 selected                            

test_activation_checkpointing.py .s                                      [  0%]
test_amp_optimizer.py s                                                  [  1%]
test_average_checkpoints.py ..                                           [  1%]
test_backtranslation_dataset.py ...                                      [  2%]
error: building of '/nix/store/ikglbsjn9vk3aamh0g1qv3hvbzv7yy8z-python3.11-fairseq-0.12.3.drv!out' from .drv file timed out after 3600 seconds
```

It does build for me locally as well, but if it gets stuck in CI and on Hydra that is no good.
