From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: 1.0.1 -> 1.0.2
Date: Mon, 25 Mar 2024 13:05:26 +0000
Message-ID: <298918.c2017968196@nixpkgs.nixlore.dev>
In-Reply-To: <298918@nixpkgs.nixlore.dev>
References: <298918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298918#issuecomment-2017968196
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`devenv version` is showing incorrect version value

```
nix-build -A devenv
/nix/store/7ylks4b16s3ga7qdksnkmxvx3y7831ax-devenv-1.0.2

./result/bin/devenv version

devenv 1.0.1 (x86_64-linux)
```
