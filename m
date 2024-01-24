From: "szucsitg" <szucsitg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: patch for libxml2.12
Date: Wed, 24 Jan 2024 14:59:55 +0000
Message-ID: <283175.c1908306399@nixpkgs.nixlore.dev>
In-Reply-To: <283175@nixpkgs.nixlore.dev>
References: <283175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283175#issuecomment-1908306399
X-GitHub-Login: szucsitg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these are the packages are failed to build:
```
5 packages failed to build:
php81Extensions.memprof php81Extensions.pinba php81Extensions.zend_test php81Extensions.zend_test.dev php81Packages.php-parallel-lint
```

without this patch 168 packages failed to build, as php cannot be compiled. unfortunately I couldn't find what could be the solution for these. I also do not have the expertise to solve it, and I spent a full day on trying to find a solution. I let you decide if it's acceptable in its current form.
