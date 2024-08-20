From: "sestrella" <sestrella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semantic-release: 24.0.0 -> 24.1.0
Date: Tue, 20 Aug 2024 01:25:46 +0000
Message-ID: <335429.c2297790001@nixpkgs.nixlore.dev>
In-Reply-To: <335429@nixpkgs.nixlore.dev>
References: <335429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335429#issuecomment-2297790001
X-GitHub-Login: sestrella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. The following commands work well:

```sh
> nix build github:r-ryantm/nixpkgs/45e20816054abcb2f5556645ea7d89476dc401b6#semantic-release
> ./result/bin/semantic-release --version
24.1.0
```
