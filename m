From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Sat, 02 Dec 2023 16:12:42 +0000
Message-ID: <271586.rc1412833418@nixpkgs.nixlore.dev>
In-Reply-To: <271586.r1760919228@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev> <271586.r1760919228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#discussion_r1412833418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-scm/setup-hook.sh b/pkgs/development/python-modules/setuptools-scm/setup-hook.sh
> @@ -0,0 +1,32 @@
> +# Let built package know its version.

reposting here to not leave the comments in the closed PR:
Should we clean up SETUPTOOLS_SCM_PRETEND_VERSION now?
