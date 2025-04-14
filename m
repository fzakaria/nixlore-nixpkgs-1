From: "ndossche" <ndossche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-ctypes: cannot build (Do not inherit LC_CTYPE from environment [tests/lc_ctype_inheritance.phpt])
Date: Mon, 14 Apr 2025 10:33:24 +0000
Message-ID: <398486.c2801265292@nixpkgs.nixlore.dev>
In-Reply-To: <398486@nixpkgs.nixlore.dev>
References: <398486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398486#issuecomment-2801265292
X-GitHub-Login: ndossche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cornedor Can you please run the following PHP script and share its output?
```
<?php
var_dump(setlocale(LC_CTYPE, "0"));
var_dump(ctype_lower("\xe4"));
```
