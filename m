From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: TLS recommendations
Date: Mon, 24 Feb 2025 10:48:03 +0000
Message-ID: <384730.c2678045344@nixpkgs.nixlore.dev>
In-Reply-To: <384730@nixpkgs.nixlore.dev>
References: <384730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384730#issuecomment-2678045344
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build --show-trace -A nixosTests.h2o
/nix/store/fajbvrr5fh80rcac46lrzsfsj8n30fcs-vm-test-run-h2o-basic
/nix/store/blscj03iybbc5mxkzpzdfag2rnxw7bdz-vm-test-run-h2o-mruby
/nix/store/chyap92zhhhdxyrfbhvadx8pk7wmfzgi-vm-test-run-h2o-tls-recommendations
```
