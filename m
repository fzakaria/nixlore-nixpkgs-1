From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Mon, 03 Aug 2026 19:42:45 +0000
Message-ID: <356387.c5170944125@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-5170944125
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The following packages depend on `pcre-cpp` which is defined as a override of `pcre`, with `variant=cpp`:

 Adding these packages to the action list would be good.
>     * [ ]  kodi [@NixOS/kodi](https://github.com/orgs/NixOS/teams/kodi)
As  aanderse wrote the next kodi release recently entered beta, but in case the next release is too late there is a [patch](https://sources.debian.org/patches/kodi/2:21.3+dfsg-1.2/workarounds/0003-pcre2.patch/) used by debian that switches to PCRE2.

>     * [ ]  eiskaltdcpp _unmaintained_
The main branch of eiskaltcpp was updated to use pcre2 around 2 years ago, so if we want to keep it in nixpkgs someone needs to backport those patches or switch from the last release to follow the master branch.
