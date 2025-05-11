From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] direwolf: refactor; direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Sun, 11 May 2025 12:38:46 +0000
Message-ID: <406106.r2831383975@nixpkgs.nixlore.dev>
In-Reply-To: <406106@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106#pullrequestreview-2831383975
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`versionCheckHook` should just work because `direwolf` will always display its version when calling for `--help` (which `versionCheckHook` already does) or getting the help menu after passing an invalid flag.

You can also set `versionCheckProgramArg` to `version`, which *is* a command in `direwolf`, but that shouldn't be necessary either.
