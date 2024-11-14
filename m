From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: fix quoting of m4_fatal
Date: Thu, 14 Nov 2024 18:15:58 +0000
Message-ID: <355948.c2477110005@nixpkgs.nixlore.dev>
In-Reply-To: <355948@nixpkgs.nixlore.dev>
References: <355948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355948#issuecomment-2477110005
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a hash mismatch

```
error: hash mismatch in fixed-output derivation '/nix/store/a0avdgs7l859rlxcb2z6y63a5kq5fsc4-ax_check_gl-fix.patch.drv':
        likely URL: https://git.savannah.gnu.org/gitweb/?p=autoconf-archive.git;a=patch;h=427e226a2fe3980388abffd6de25ed6b9591cce3
         specified: sha256-ajmyhz7boaRsM6wfLuKkZMo6pC53FwABX6p6ZcsoMV8=
            got:    sha256-gQbfXqfhpjjsUek6A4xqmnHdKPayhZhcXk6o4O+7Iqo=

```
