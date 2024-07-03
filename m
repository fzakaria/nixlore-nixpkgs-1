From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ligo:_1.6.0_=E2=86=92_1.7.1?=
Date: Wed, 03 Jul 2024 19:41:44 +0000
Message-ID: <324231.r2157236508@nixpkgs.nixlore.dev>
In-Reply-To: <324231@nixpkgs.nixlore.dev>
References: <324231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324231#pullrequestreview-2157236508
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LIGO compiles and runs correctly in some quick tests. The version output looks "funny", but I don't think that is on us.
```
./ligo version
((build_time(1970-01-01 01:00:00.000000+01:00))(x_library_inlining false)(portable_int63 true)(dynlinkable_code false)(ocaml_version"")(executable_path"")(build_system""))
1.7.1
```

Reviewed-by: ulrikstrid <ulrikstrid@users.noreply.github.com>
