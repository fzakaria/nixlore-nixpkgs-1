From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Tue, 18 Mar 2025 16:59:02 +0000
Message-ID: <390996.rc2001525097@nixpkgs.nixlore.dev>
In-Reply-To: <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev> <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#discussion_r2001525097
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/errors.py b/nixos/lib/test-driver/src/test_driver/errors.py
> @@ -0,0 +1,16 @@
> +class TestScriptError(Exception):
> +    """
> +    An exception that indicates that the test
> +    failed. This gets special treatment,
> +    i.e. only stack frames from `testScript`
> +    are printed and the error gets prefixed
> +    with `!!!` to make it easier to spot
> +    between other log-lines.

```suggestion
    An exception that indicates that the test script failed.
    This gets special treatment:
    - only stack frames from `testScript` are printed
    - the error gets prefixed with `!!!` to make it easier to spot between other log-lines.
```
Reflowed, bit easier to read
