From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.holistic-trace-analysis: init at 0.5.0
Date: Sat, 28 Feb 2026 16:16:21 +0000
Message-ID: <421780.rc2867610708@nixpkgs.nixlore.dev>
In-Reply-To: <421780.patch.9a6f247002c4@nixpkgs.nixlore.dev>
References: <421780@nixpkgs.nixlore.dev> <421780.patch.9a6f247002c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421780#discussion_r2867610708
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/holistic-trace-analysis/default.nix b/pkgs/development/python-modules/holistic-trace-analysis/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pydot,
> +  pytestCheckHook,
> +  setuptools,
> +  torch,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "HolisticTraceAnalysis";

```suggestion
  pname = "holistictraceanalysis";
```
