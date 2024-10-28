From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyditz: fix build
Date: Mon, 28 Oct 2024 07:48:59 +0000
Message-ID: <351822.rc1818516843@nixpkgs.nixlore.dev>
In-Reply-To: <351822.rc1818513528@nixpkgs.nixlore.dev>
References: <351822@nixpkgs.nixlore.dev> <351822.rc1818513528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351822#discussion_r1818516843
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyditz/package.nix b/pkgs/by-name/py/pyditz/package.nix
> @@ -12,21 +12,21 @@ python3Packages.buildPythonApplication rec {
> [...]
>    propagatedBuildInputs = with python3Packages; [
>      pyyaml
>      six
>      jinja2
>      cerberus
>    ];
>  
> -  nativeCheckInputs = with python3Packages; [ unittestCheckHook ];

```
$ find -name "*.py"             
./ditz/vcs.py
./ditz/util.py
./ditz/term.py
./ditz/database.py
./ditz/settings.py
./ditz/docopt/doccmd.py
./ditz/docopt/docoptions.py
./ditz/docopt/__init__.py
./ditz/docopt/docopt.py
./ditz/__main__.py
./ditz/flags.py
./ditz/logger.py
./ditz/schemas.py
./ditz/commands.py
./ditz/config.py
./ditz/editor.py
./ditz/files.py
./ditz/plugin.py
./ditz/exporter.py
./ditz/__init__.py
./ditz/display.py
./ditz/objects.py
./ditz/colorize.py
./ditz/command/info.py
./ditz/command/builtin.py
./ditz/command/issue.py
./ditz/command/project.py
./ditz/command/utils.py
./ditz/command/__init__.py
./ditz/console.py
./ditz/session.py
./setup.py
```

@fabaff I didn't find any tests from pypi tarball.
