From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Sat, 20 Jul 2024 16:29:10 +0000
Message-ID: <289690.c2241199282@nixpkgs.nixlore.dev>
In-Reply-To: <289690@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#issuecomment-2241199282
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
configure: error: cannot run test program while cross compiling
```

The `configure` script appears to be trying to test for something on the target platform. Does setting `texinfo_cv_sys_iconv_converts_euc_cn=yes` in `configureFlags` when cross-compiling allow the build to succeed?
