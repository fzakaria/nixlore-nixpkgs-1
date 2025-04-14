From: "ndossche" <ndossche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-ctypes: cannot build (Do not inherit LC_CTYPE from environment [tests/lc_ctype_inheritance.phpt])
Date: Mon, 14 Apr 2025 09:42:04 +0000
Message-ID: <398486.c2801110667@nixpkgs.nixlore.dev>
In-Reply-To: <398486@nixpkgs.nixlore.dev>
References: <398486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398486#issuecomment-2801110667
X-GitHub-Login: ndossche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither on my Linux machine or on the macOS Ventura machine do I get a failure.
It's possible that the test is assuming something about the environment or that some locale data has changed.
It would be useful to see the output and environment variables. The output can be obtained by running `./sapi/cli/php ./run-tests.php --show-diff --show-out ext/ctype`
