From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1: 1.7.0 -> 1.8.0
Date: Thu, 21 Dec 2023 13:45:23 +0000
Message-ID: <273751.c1866274754@nixpkgs.nixlore.dev>
In-Reply-To: <273751@nixpkgs.nixlore.dev>
References: <273751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273751#issuecomment-1866274754
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing a hash mismatch on staging-next during the [manual build](https://github.com/NixOS/nixpkgs/actions/runs/7288739241/job/19861891339?pr=275620).

```
unpacking source archive /build/archive.tar.gz?sha=v1.8.0
error: hash mismatch in fixed-output derivation '/nix/store/xyivj7m48knglbs51vkxr3hpknw8hh2g-source.drv':
         specified: sha256-tZ5HwTKM7uJ4QGUYc4tDD0xbv/9aU/rQjCHWu9QAb9s=
            got:    sha256-JV65VuEPJBrADsGviBnE6EgZmbqJ4Z4qli6cAfUMmkw=
```

cc #275620
