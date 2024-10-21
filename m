From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlsinfo: init at 0.1.41
Date: Mon, 21 Oct 2024 20:50:40 +0000
Message-ID: <349951.r2383283160@nixpkgs.nixlore.dev>
In-Reply-To: <349951@nixpkgs.nixlore.dev>
References: <349951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349951#pullrequestreview-2383283160
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/349951#issuecomment-2427690317)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-349951-1]$ tlsinfo github.com
NET Local Address          : 192.168.1.33
NET Local Port             : 37094
NET Remote Address         : 140.82.121.4
NET Remote Port            : 443
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
