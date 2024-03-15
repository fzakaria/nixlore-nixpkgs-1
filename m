From: "sestrella" <sestrella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semantic-release: 23.0.2 -> 23.0.3
Date: Fri, 15 Mar 2024 16:58:27 +0000
Message-ID: <296167.c2000074140@nixpkgs.nixlore.dev>
In-Reply-To: <296167@nixpkgs.nixlore.dev>
References: <296167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296167#issuecomment-2000074140
X-GitHub-Login: sestrella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything looks fine on my end:

```sh
> nix build github:r-ryantm/nixpkgs/f0d83864ef5eb843dce83cbb9c808985b4eb6235#semantic-release
> ./result/bin/semantic-release --version
23.0.3
```
