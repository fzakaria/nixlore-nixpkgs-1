From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunistring: 1.2 -> 1.3
Date: Wed, 11 Dec 2024 07:01:49 +0000
Message-ID: <349697.c2533790181@nixpkgs.nixlore.dev>
In-Reply-To: <349697@nixpkgs.nixlore.dev>
References: <349697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349697#issuecomment-2533790181
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW when `doCheck = true;` these are the failing tests.
```
.. contents:: :depth: 2

FAIL: test-striconveh
=====================

test-striconveh.c:256: assertion 'retval == -1 && errno == EILSEQ' failed
FAIL test-striconveh (exit status: 134)

FAIL: test-striconveha
======================

test-striconveha.c:108: assertion 'retval == -1 && errno == EILSEQ' failed
FAIL test-striconveha (exit status: 134)

FAIL: test-u16-conv-to-enc
==========================

uniconv/test-u16-conv-to-enc.c:106: assertion 'result == NULL' failed
FAIL test-u16-conv-to-enc (exit status: 134)

FAIL: test-u16-strconv-to-enc
=============================

uniconv/test-u16-strconv-to-enc.c:70: assertion 'result == NULL && errno == EILSEQ' failed
FAIL test-u16-strconv-to-enc (exit status: 134)

FAIL: test-u32-conv-to-enc
==========================

uniconv/test-u32-conv-to-enc.c:106: assertion 'result == NULL' failed
FAIL test-u32-conv-to-enc (exit status: 134)

FAIL: test-u32-strconv-to-enc
=============================

uniconv/test-u32-strconv-to-enc.c:69: assertion 'result == NULL && errno == EILSEQ' failed
FAIL test-u32-strconv-to-enc (exit status: 134)

FAIL: test-u8-conv-to-enc
=========================

uniconv/test-u8-conv-to-enc.c:106: assertion 'result == NULL' failed
FAIL test-u8-conv-to-enc (exit status: 134)

FAIL: test-u8-strconv-to-enc
============================

uniconv/test-u8-strconv-to-enc.c:61: assertion 'result == NULL && errno == EILSEQ' failed
FAIL test-u8-strconv-to-enc (exit status: 134)

```
