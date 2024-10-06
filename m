From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.4.3 -> 1.14.5
Date: Sun, 06 Oct 2024 18:43:20 +0000
Message-ID: <345946.c2395540333@nixpkgs.nixlore.dev>
In-Reply-To: <345946@nixpkgs.nixlore.dev>
References: <345946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345946#issuecomment-2395540333
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't give too much attention to the `hdf5.passthru.tests` failing on `staging`. It seems much less leaf packages fail to build there (situation is more severe on Darwin, as usual). The `nixpkgs-review` report against `master` is fairly convincing. I iterated using `hydra-check` all the failures reported there and the following list indicate new failures, with maintainers cc'd

- `hydrus`: @evanjs @dali99
- `paperless-ngx`: @leona-ya @SuperSandro2000 @erikarvstedt
- `pdi`: @GaetanLepage
- `python31{1,2}Packages.torchrl`: @GaetanLepage

Let's give them a few days to check this.
