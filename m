From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pyballista, a python module for Apache Ballista
Date: Thu, 24 Oct 2024 06:44:47 +0000
Message-ID: <304762.rc1814364215@nixpkgs.nixlore.dev>
In-Reply-To: <304762.patch.039d9016bebe@nixpkgs.nixlore.dev>
References: <304762@nixpkgs.nixlore.dev> <304762.patch.039d9016bebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304762#discussion_r1814364215
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyballista/default.nix b/pkgs/development/python-modules/pyballista/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    src = "${wheel}/${project_name}-${project_version}-${wheel_tail}.whl";
> +
> +    doCheck = false;
> +
> +    pythonImportChecks = [project_name];
> +
> +    meta = {
> +      description = "Python module for Apache Ballista, a distributed compute platform primarily implemented in Rust, largely inspired by Spark, and powered by Apache Arrow.";

```suggestion
      description = "Python module for Apache Ballista";
```
