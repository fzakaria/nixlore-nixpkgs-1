From: "cornedor" <cornedor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-ctypes: cannot build (Do not inherit LC_CTYPE from environment [tests/lc_ctype_inheritance.phpt])
Date: Mon, 14 Apr 2025 10:35:29 +0000
Message-ID: <398486.c2801270349@nixpkgs.nixlore.dev>
In-Reply-To: <398486@nixpkgs.nixlore.dev>
References: <398486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398486#issuecomment-2801270349
X-GitHub-Login: cornedor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nielsdos 
```
php-src on  master [✘?] via 🐘
❯ ./sapi/cli/php ./test.php
string(7) "C.UTF-8"
bool(true)
```
