From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiflooter: init at 1.0.0
Date: Sun, 14 Jan 2024 09:50:44 +0000
Message-ID: <279366.r1820190983@nixpkgs.nixlore.dev>
In-Reply-To: <279366@nixpkgs.nixlore.dev>
References: <279366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279366#pullrequestreview-1820190983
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/279366#issuecomment-1890902036)

- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-279366]$ ./results/exiflooter/bin/exifLooter -h
ExifLooter finds GeoLocation Metadata and display. You can use with pipe and flags

Usage:
  exifLooter [flags]

Flags:
  -d, --directory string   Specify a directory for Analyzing
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
