From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {ungoogled-,}chromium,chromedriver: 119.0.6045.199/105 -> 120.0.6099.71
Date: Wed, 06 Dec 2023 21:16:14 +0000
Message-ID: <272487.c1843703385@nixpkgs.nixlore.dev>
In-Reply-To: <272487@nixpkgs.nixlore.dev>
References: <272487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272487#issuecomment-1843703385
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/mdd1nzcfwkinw5mmjw3vnyns7qqknkrv-vm-test-run-chromium-stable
/nix/store/96fmx186k2yhk3ngcpdz0c5zn04mq0j1-vm-test-run-chromium-ungoogled
```
