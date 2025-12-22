From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad Error/Crash when saving Symbol or Footprint Libraries
Date: Mon, 22 Dec 2025 01:26:11 +0000
Message-ID: <347150.c3679914631@nixpkgs.nixlore.dev>
In-Reply-To: <347150@nixpkgs.nixlore.dev>
References: <347150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347150#issuecomment-3679914631
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```sh
# before:
$ ls -l .config/kicad/9.0/ | grep -E '.*-table'
.rw-r--r--  204 jack 17 Dec 16:23 design-block-lib-table
.r--r--r--  24k jack 21 Dec 17:14 fp-lib-table
.r--r--r--  33k jack 21 Dec 17:05 sym-lib-table
# after:
$ ls -l .config/kicad/9.0/ | grep -E '.*-table'
.rw-r--r--  204 jack 17 Dec 16:23 design-block-lib-table
.rw-r--r--  24k jack 21 Dec 17:14 fp-lib-table
.rw-r--r--  33k jack 21 Dec 17:05 sym-lib-table
```
