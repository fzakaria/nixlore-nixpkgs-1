From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: 0.15.11 -> 0.16.0
Date: Thu, 09 Nov 2023 23:18:24 +0000
Message-ID: <266361.c1804832027@nixpkgs.nixlore.dev>
In-Reply-To: <266361@nixpkgs.nixlore.dev>
References: <266361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266361#issuecomment-1804832027
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently broken due to
```
Disabled tests path "tests/pytest_tests/unit_tests_old/test_keras.py" does not exist. Aborting
```
