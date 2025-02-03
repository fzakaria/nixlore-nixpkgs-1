From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparse: move to by-name and modernize
Date: Mon, 03 Feb 2025 16:33:49 +0000
Message-ID: <378371.c2631499962@nixpkgs.nixlore.dev>
In-Reply-To: <378371@nixpkgs.nixlore.dev>
References: <378371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378371#issuecomment-2631499962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Test build returned 1
/nix/store/rcncg7zgbdb9x02iv699a6zl63dnl21x-CODE.c: note: in included file:
/nix/store/hn4s3cq7368jkb2db02gzxhdzfa3g9zp-glibc-2.40-36-dev/include/stdio.h:34:11: error: unable to open 'stddef.h'
error: builder for '/nix/store/xvf7fsas4bq6ap2jndaxv7raiwjz84zr-sparse-tests.drv' failed with exit code 1;
```

Should that fail?
