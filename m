From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] WIP: python3Packages.pytestCheckXfailHook: init
Date: Sun, 29 Oct 2023 15:22:33 +0000
Message-ID: <264175.rc1375457273@nixpkgs.nixlore.dev>
In-Reply-To: <264175.patch.1cf697174b40@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev> <264175.patch.1cf697174b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175#discussion_r1375457273
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-xfail-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-xfail-hook.sh
> @@ -0,0 +1,7 @@
> +# Setup hook ensuring pytest_nixpkgs_network_xfail runs during pytestCheckPhase
> +echo "Sourcing pytest-check-network-fail-hook"

```suggestion
echo "Sourcing pytest-check-network-xfail-hook"
```
