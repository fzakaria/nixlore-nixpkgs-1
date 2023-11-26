From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlpath: mark as broken
Date: Sun, 26 Nov 2023 17:09:52 +0000
Message-ID: <270193.rc1405436008@nixpkgs.nixlore.dev>
In-Reply-To: <270193.patch.02e9c1685dae@nixpkgs.nixlore.dev>
References: <270193@nixpkgs.nixlore.dev> <270193.patch.02e9c1685dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270193#discussion_r1405436008
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yamlpath/default.nix b/pkgs/development/tools/yamlpath/default.nix
> @@ -46,5 +46,6 @@ python3.pkgs.buildPythonApplication rec {
>       '';
>      license = licenses.isc;
>      maintainers = with maintainers; [ Flakebi ];
> +    broken = true;

Could be helpful to add a comment about the issue.

```suggestion
   # No support for ruamel.yaml > 0.17.21 
   # https://github.com/wwkimball/yamlpath/issues/217
    broken = true;
```
