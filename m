From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Wed, 19 Mar 2025 07:53:16 +0000
Message-ID: <390996.rc2002664806@nixpkgs.nixlore.dev>
In-Reply-To: <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev> <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#discussion_r2002664806
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/errors.py b/nixos/lib/test-driver/src/test_driver/errors.py
> @@ -0,0 +1,16 @@
> [...]
> +    i.e. only stack frames from `testScript`
> +    are printed and the error gets prefixed
> +    with `!!!` to make it easier to spot
> +    between other log-lines.
> +    """
> +
> +
> +class NixOSRequestedAssertionFailed(TestScriptError):

About naming, I'm thinking the `NixOS` prefix isn't really useful 🤔
