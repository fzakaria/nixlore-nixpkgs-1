From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 15:57:35 +0000
Message-ID: <307068.rc1661259822@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661259822
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -5,16 +5,18 @@
> [...]
>  from fnmatch import fnmatch
>  from collections import defaultdict
>  from contextlib import contextmanager
>  from dataclasses import dataclass
>  from itertools import chain
>  from pathlib import Path, PurePath
> -from typing import DefaultDict, Iterator, List, Optional, Set, Tuple
> +from typing import DefaultDict, Generator, Iterator, List, Optional, Set, Tuple

Python typing note:

List, Set, and Tuple are [deprecated aliases](https://docs.python.org/3/library/typing.html#aliases-to-built-in-types) to `list`, `set`, and `tuple` respectively.
