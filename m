From: "thebitstick" <thebitstick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=E2=80=9Cnix-env_--upgrade=E2=80=9D_says_=E2=80=9CUnsupport?= =?utf-8?q?ed_Nix_system:_aarch64-darwin=E2=80=9D?=
Date: Tue, 19 Dec 2023 19:48:07 +0000
Message-ID: <274817.c1863380667@nixpkgs.nixlore.dev>
In-Reply-To: <274817@nixpkgs.nixlore.dev>
References: <274817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274817#issuecomment-1863380667
X-GitHub-Login: thebitstick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here on
```shell
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(thebitstick): `"nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/Users/thebitstick/.nix-defexpr/channels/nixpkgs`
 ```
