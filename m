From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services: openvpn: servers: authUserPass: allow to be a path
Date: Mon, 16 Jun 2025 00:02:49 +0000
Message-ID: <395982.c2974774419@nixpkgs.nixlore.dev>
In-Reply-To: <395982@nixpkgs.nixlore.dev>
References: <395982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395982#issuecomment-2974774419
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A openvpn.tests
/nix/store/bhx601rjxx8a7b93ymbmyf8jd6a8b6g4-vm-test-run-initrd-network-openvpn
/nix/store/y5jgkmi8q4486yjlwmmb1xa7cnwhdi4b-vm-test-run-initrd-network-openvpn
```

Semantically identical to my local changes, we're good.
