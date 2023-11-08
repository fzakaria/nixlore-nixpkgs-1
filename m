From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-10-26
Date: Wed, 08 Nov 2023 07:47:40 +0000
Message-ID: <263535.c1801255028@nixpkgs.nixlore.dev>
In-Reply-To: <263535@nixpkgs.nixlore.dev>
References: <263535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263535#issuecomment-1801255028
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @amjoseph-nixpkgs, that is ok though seems like the conflict resolution wasn't succesful since that doesn't eval either :C


```
       error: undefined variable 'pythonForBuild'

       at /home/fabian/Development/Open/nixpkgs/main/pkgs/development/interpreters/python/hooks/default.nix:232:26:

          231|       substitutions = {
          232|         sphinxBuild = "${pythonForBuild.pkgs.sphinx}/bin/sphinx-build";
             |                          ^
          233|       };
```
