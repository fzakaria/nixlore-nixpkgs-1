From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: stepbrobd change email and fingerprint
Date: Wed, 06 Dec 2023 18:20:19 +0000
Message-ID: <272528.c1843435892@nixpkgs.nixlore.dev>
In-Reply-To: <272528@nixpkgs.nixlore.dev>
References: <272528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272528#issuecomment-1843435892
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
$ nix-instantiate --eval maintainers/scripts/check-maintainers-sorted.nix
"all good!"
$ nix-build lib/tests/maintainers.nix
/nix/store/3zv9pnamf3zbsk2qnh6vm5i0jlbpqcca-checked-maintainers-success
```
