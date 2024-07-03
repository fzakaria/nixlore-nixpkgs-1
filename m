From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-local: init at 0.18.2
Date: Wed, 03 Jul 2024 17:19:52 +0000
Message-ID: <323981.c2206846958@nixpkgs.nixlore.dev>
In-Reply-To: <323981@nixpkgs.nixlore.dev>
References: <323981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323981#issuecomment-2206846958
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Can’t run `pytestCheckHook` because the tests are integration tests and expect `localstack` to be present, which in turn expects `docker` to be running.
- There is no `pythonImportsCheck` because the package only outputs a binary: `tflocal`
