From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyclonedx-cli: init at 0.25.0; sbom-utility: init at 0.15.0
Date: Fri, 19 Apr 2024 10:07:09 +0000
Message-ID: <299753.r2011042966@nixpkgs.nixlore.dev>
In-Reply-To: <299753@nixpkgs.nixlore.dev>
References: <299753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299753#pullrequestreview-2011042966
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/299753#issuecomment-2066114661)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
$ ./result/bin/cyclonedx --version
0.25.0
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
