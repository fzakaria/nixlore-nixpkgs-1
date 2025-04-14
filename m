From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-ctypes: cannot build (Do not inherit LC_CTYPE from environment [tests/lc_ctype_inheritance.phpt])
Date: Mon, 14 Apr 2025 07:21:18 +0000
Message-ID: <398486.c2800706173@nixpkgs.nixlore.dev>
In-Reply-To: <398486@nixpkgs.nixlore.dev>
References: <398486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398486#issuecomment-2800706173
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an issue opened upstream about this issue? Perhaps @nielsdos knows something?

edit: in the meantime, I made a PR to disable that test to unblock the situation.
