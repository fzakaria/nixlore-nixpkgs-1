From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-web-calendar: 1.42 -> 1.48
Date: Wed, 12 Mar 2025 19:20:45 +0000
Message-ID: <385801.rc1992159289@nixpkgs.nixlore.dev>
In-Reply-To: <385801.patch.473c1988ab0e@nixpkgs.nixlore.dev>
References: <385801@nixpkgs.nixlore.dev> <385801.patch.473c1988ab0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385801#discussion_r1992159289
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icalendar-compatibility/default.nix b/pkgs/development/python-modules/icalendar-compatibility/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    git
> +  ];
> +
> +  pythonImportsCheck = [ "icalendar_compatibility" ];
> +
> +  # env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
https://github.com/NixOS/nixpkgs/issues/208242
