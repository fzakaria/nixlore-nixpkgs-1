From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] direwolf: refactor; direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Sun, 11 May 2025 21:14:07 +0000
Message-ID: <406106.c2870200428@nixpkgs.nixlore.dev>
In-Reply-To: <406106@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106#issuecomment-2870200428
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> versionCheckHook should just work because direwolf will always display its version when calling for --help (which versionCheckHook already does) or getting the help menu after passing an invalid flag.

There is no `--help` command. When calling `direwolf --help` (or even just `direwolf` on its own), the exit code is 1 (nonzero) and therefore `versionCheckHook` will fail.
