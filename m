From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `tcal` (from `gcal` package): `gcal: No such file or directory`
Date: Thu, 04 Jul 2024 17:14:58 +0000
Message-ID: <324609.c2209369313@nixpkgs.nixlore.dev>
In-Reply-To: <324609@nixpkgs.nixlore.dev>
References: <324609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324609#issuecomment-2209369313
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me on unstable.

The code documentation says:

> The program first tries to use the `gcal' executable which is specified in the environment variable $GCALPROG if it is set, otherwise it will be searched using the $PATH environment variable.

Sor you can make sure that the `gcal` directory is in `$PATH` or it is set in `$GCALPROG`.

If you installed with `environment.systemPackages` in the system configuration, it should be in `$PATH`.
