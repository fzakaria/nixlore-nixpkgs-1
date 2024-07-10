From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grass: pin to python 3.11
Date: Wed, 10 Jul 2024 12:59:39 +0000
Message-ID: <325731.c2220450340@nixpkgs.nixlore.dev>
In-Reply-To: <325731@nixpkgs.nixlore.dev>
References: <325731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325731#issuecomment-2220450340
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The be more precise: Without this PR, `qgis` fails to evaluate:

```
error: wxpython-4.2.1 not supported for interpreter python3.12
```

With the grass changes `qgis` builds but fails to start.

With the grass and qgis changes from this PR, `qgis` works. `qgis-ltr` fails in the same way with or without the changes in this PR but the changes _are_ necessary until wxpython supports python 3.12.
