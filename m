From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.httpie: 3.2.3 -> 3.2.4
Date: Sun, 03 Nov 2024 10:02:06 +0000
Message-ID: <353279.c2453367365@nixpkgs.nixlore.dev>
In-Reply-To: <353279@nixpkgs.nixlore.dev>
References: <353279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353279#issuecomment-2453367365
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/7ffd9ae656aec493492b44d0ddfb28e79a1ea25d/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [x] executables tested on x86-64 (not `httpie` program)
- [ ] all depending packages build
- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~
- [ ] ~~patches that are remotely available are fetched rather than vendored~~

##### Possible improvements

Repo name changed from `httpie` to `cli`, here is what `http` (built with this this pull request, after cherry-picking onto current [`nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/7ffd9ae656aec493492b44d0ddfb28e79a1ea25d)) says:

```
> result/http https://github.com/httpie/httpie
HTTP/1.1 301 Moved Permanently
[...]
Location: https://github.com/httpie/cli
```

That should probably be adapted in the package file (in `src` and in `changelog`), but that should not block the pull request at hand.

##### Comments

Works fine! I approve, can be merged!
