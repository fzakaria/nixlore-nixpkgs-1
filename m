From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package s3scanner
Date: Fri, 05 Jan 2024 09:57:17 +0000
Message-ID: <278867.r1805655569@nixpkgs.nixlore.dev>
In-Reply-To: <278867@nixpkgs.nixlore.dev>
References: <278867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278867#pullrequestreview-1805655569
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden

##### Possible improvements

Adding [passthru.tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)

#### Comments

Wondering why `doCheck` is set to false 🤔

Reviewed-by: GetPsyched <GetPsyched@users.noreply.github.com>
