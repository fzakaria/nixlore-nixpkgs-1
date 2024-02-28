From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.89.0 -> 0.90.1
Date: Wed, 28 Feb 2024 09:52:34 +0000
Message-ID: <291950.c1968614744@nixpkgs.nixlore.dev>
In-Reply-To: <291950@nixpkgs.nixlore.dev>
References: <291950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291950#issuecomment-1968614744
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the test that fails
```
---- const_::const_string_interpolation stdout ----
       > === stderr
       >
       > thread 'const_::const_string_interpolation' panicked at tests/const_/mod.rs:118:5:
       > assertion failed: `(left == right)`
       >
       > Diff < left / right > :
       > <var: 2, date: Sat, 27 Feb 2021 13:55:40 +0000 (3 years ago), file size: 2.0 KiB
       > >var: 2, date: Sat, 27 Feb 2021 13:55:40 +0000 (2 years ago), file size: 2.0 KiB
```
Someone will laugh (or cry).

I'm testing on local that it's properly disabled. They will probably fix it in the next release.
