From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetfinder: init at v0.1.1
Date: Thu, 18 Jan 2024 21:05:53 +0000
Message-ID: <279165.r1830555581@nixpkgs.nixlore.dev>
In-Reply-To: <279165@nixpkgs.nixlore.dev>
References: <279165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279165#pullrequestreview-1830555581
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/279165#issuecomment-1898336456)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-279165]$ ./results/assetfinder/bin/assetfinder -h
Usage of ./results/assetfinder/bin/assetfinder:
  -subs-only
    	Only include subdomains of search domain
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
