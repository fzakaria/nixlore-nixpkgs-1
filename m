From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netboxPlugins.netbox-branching: init at 1.2.1
Date: Fri, 11 Jul 2025 17:59:53 +0000
Message-ID: <382309.rc2201454690@nixpkgs.nixlore.dev>
In-Reply-To: <382309@nixpkgs.nixlore.dev>
References: <382309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382309#discussion_r2201454690
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
> @@ -216,6 +216,8 @@ buildPythonPackage rec {
>      # https://github.com/psycopg/psycopg/pull/915
>      "tests/test_notify.py"
>      "tests/test_notify_async.py"
> +
> +    "tests/test_concurrency.py"

> * Make sure the tests are enabled using for example [`pytestCheckHook`](#using-pytestcheckhook) and, in the case of
  libraries, are passing for all interpreters. If certain tests fail they can be
  disabled individually. Try to avoid disabling the tests altogether. In any
  case, **when you disable tests, leave a comment explaining not only _what_ the failure
  is but _why_ the test failure can be ignored** for safe distribution with nixpkgs.

quoted from the Python section of the manual.
