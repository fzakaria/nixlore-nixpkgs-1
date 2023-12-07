From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Update site.tmac to conceal glyph usage errors
Date: Thu, 07 Dec 2023 14:45:03 +0000
Message-ID: <272490.c1845470875@nixpkgs.nixlore.dev>
In-Reply-To: <272490@nixpkgs.nixlore.dev>
References: <272490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272490#issuecomment-1845470875
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another difference is that the Nixpkgs `site.tmac` customises the following

```
.ds doc-default-operating-system Nixpkgs
.ds doc-volume-operating-system Nixpkgs
```

I find this helpful for nixpkgs on macOS as it allows me differentiate between system manpages, e.g. `/usr/bin/man ls` and nixpkgs manpages. So if `site.tmac` is fetched the `default.nix` should add those customisations.
