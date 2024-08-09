From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytorch-lightning: 2.3.3 -> 2.4.0
Date: Fri, 09 Aug 2024 11:04:05 +0000
Message-ID: <333415.c2277700789@nixpkgs.nixlore.dev>
In-Reply-To: <333415@nixpkgs.nixlore.dev>
References: <333415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333415#issuecomment-2277700789
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to wait for the next release of [finetuning-scheduler](https://github.com/speediedan/finetuning-scheduler):
```
Checking runtime dependencies for finetuning_scheduler-2.3.3-py3-none-any.whl
  - pytorch-lightning<2.3.4,>=2.3.0 not satisfied by version 2.4.0
```
