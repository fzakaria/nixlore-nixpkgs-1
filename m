From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: pressure-vessel does not detect pre-generated locales
Date: Wed, 04 Dec 2024 16:06:41 +0000
Message-ID: <354887.c2517885061@nixpkgs.nixlore.dev>
In-Reply-To: <354887@nixpkgs.nixlore.dev>
References: <354887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354887#issuecomment-2517885061
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this is still happening on nixos-unstable though [the PR has landed](https://nixpkgs-tracker.ocfox.me/?pr=354899)

```
$ printenv LOCALE_ARCHIVE
/run/current-system/sw/lib/locale/locale-archive
```

```
setlocale "en_US.UTF-8": No such file or directory
pressure-vessel-locale-gen: Missing locale en_US.UTF-8 (found in $LANG)
pressure-vessel-locale-gen: Generating locale en_US.UTF-8...
pressure-vessel-locale-gen: Generated locale en_US.UTF-8 successfully
pressure-vessel-adverb[680525]: W: Container startup will be faster if missing locales are created at OS level
```
