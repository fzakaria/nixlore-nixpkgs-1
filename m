From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre2: man pages like `pcre2syntax` are not installed
Date: Sun, 13 Oct 2024 04:24:16 +0000
Message-ID: <348167.c2408817048@nixpkgs.nixlore.dev>
In-Reply-To: <348167@nixpkgs.nixlore.dev>
References: <348167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348167#issuecomment-2408817048
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The man pages for the cli tools (man1) are installed with `pcre2.man`, but the ones for the library/development (man3) are in `pcre2.devdoc`. Install both and you'll have access to both `/nix/store/lpcrj32w4x8rd61z3ggp5j5s7hggaw6k-pcre2-10.44-man/share/man/man1/pcre2test.1.gz` and `/nix/store/l2n6ah16l0lyd6gavdm9z4bbsfrwnx6n-pcre2-10.44-devdoc/share/man/man3/pcre2syntax.3.gz`.

(unless there are some extra issues on top of that - feel free to reopen if I missed something)
