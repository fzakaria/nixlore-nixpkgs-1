From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs eval time is increasing too fast
Date: Tue, 18 Jun 2024 00:21:55 +0000
Message-ID: <320528.c2174674717@nixpkgs.nixlore.dev>
In-Reply-To: <320528@nixpkgs.nixlore.dev>
References: <320528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2174674717
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Eval History

Command measured:
> time nix-env --query --available --out-path --file ./. > /dev/null

### release-24.05 (ff919737191aef57a530c9c7e94a1f73eb017a41)

user 1m50,262s
user 1m48,587s
user	1m50,375s

## release-23.11(f0d1115bc6749a62c304280880933f2c64b2ba87)

user	1m26,884s
user	1m26,785s

## release-23.05 (9a333eaa80901efe01df07eade2c16d183761fa3)

user	1m26,971s
user	1m26,688s

## release-22.11 (ea4c80b39be4c09702b0cb3b42eab59e2ba4f24b)

user	0m59,795s
user	0m59,473s

## release-22.05 (380be19fbd2d9079f677978361792cb25e8a3635)

user	0m43,354s
user	0m43,409s

## release-21.11 (2766f77c32e171a04d59b636a91083bae862274e)

user	0m36,231s
user	0m35,882s
