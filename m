From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persepolis: 4.0.1 -> 5.0.1
Date: Tue, 08 Oct 2024 07:42:01 +0000
Message-ID: <347117.c2399088390@nixpkgs.nixlore.dev>
In-Reply-To: <347117@nixpkgs.nixlore.dev>
References: <347117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347117#issuecomment-2399088390
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pending `persepolis.passthru.tests` on aarch64-darwin can be ignored. Persepolis doesn't define passthru tests, as confirmed by running this on my aarch64-darwin machine:

```
$ nix-build -A pkgs.persepolis.passthru.tests
error: attribute 'tests' in selection path 'pkgs.persepolis.passthru.tests' not found
```
