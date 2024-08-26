From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.scapy
Date: Mon, 26 Aug 2024 17:41:50 +0000
Message-ID: <304452.c2310732096@nixpkgs.nixlore.dev>
In-Reply-To: <304452@nixpkgs.nixlore.dev>
References: <304452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304452#issuecomment-2310732096
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scapy builds fine on master and release-24.05 branches today:

```
$ git checkout master && git pull && git rev-parse HEAD && nix-build -A python312Packages.scapy -A python3Packages.scapy
Switched to branch 'master'
Your branch is up to date with 'origin/master'.
Already up to date.
e87eca7eb7c68d850f47b8c8a8925418248c0548
/nix/store/kpxxlm2wcrkzjid6gz3ys67dz54v9zbi-python3.12-scapy-2.5.0
/nix/store/kpxxlm2wcrkzjid6gz3ys67dz54v9zbi-python3.12-scapy-2.5.0

$ git checkout release-24.05 && git pull && git rev-parse HEAD && nix-build -A python312Packages.scapy -A python3Packages.scapy
Switched to branch 'release-24.05'
Your branch is up to date with 'origin/release-24.05'.
Already up to date.
56cba09f7ce70aace514a994cbcfedaa619647fa
/nix/store/rqpk89i5wwcq9m0zlq2ng3c5diik7y96-python3.12-scapy-2.5.0
/nix/store/irbghx70l0ml8dnlbyj8x2zh0zwsiqph-python3.11-scapy-2.5.0
```
