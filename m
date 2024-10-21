From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build failure: `python3Packages.flaks-mail`
Date: Mon, 21 Oct 2024 17:18:41 +0000
Message-ID: <349350.c2427298481@nixpkgs.nixlore.dev>
In-Reply-To: <349350@nixpkgs.nixlore.dev>
References: <349350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349350#issuecomment-2427298481
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be building for me with the following command:
```shell
$ nix build github:NixOS/nixpkgs/nixpkgs-unstable#python3Packages.flask-mail
```

Are you possibly on a revision of `nixpkgs-unstable` prior to the merge?
