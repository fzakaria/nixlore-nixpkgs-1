From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sun, 08 Jun 2025 09:28:20 +0000
Message-ID: <403839.rc2134565542@nixpkgs.nixlore.dev>
In-Reply-To: <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2134565542
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -115,3 +115,12 @@ A nominal type marker, always `"configuration"`.
>  #### `class` {#module-system-lib-evalModules-return-value-_configurationClass}
>  
>  The [`class` argument](#module-system-lib-evalModules-param-class).
> +
> +#### `graph` {#module-system-lib-evalModules-return-value-graph}
> +
> +Represents all the modules that took part in the evaluation.
> +It is a list of `ModuleGraph` where `ModuleGraph` has the following attributes:

```suggestion
It is a list of `ModuleGraph` where `ModuleGraph` is defined as an attribute set with the following attributes:
```
