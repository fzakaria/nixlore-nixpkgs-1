From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Sun, 20 Oct 2024 11:04:35 +0000
Message-ID: <342365.rc1807775499@nixpkgs.nixlore.dev>
In-Reply-To: <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1807775499
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,267 @@
> [...]
> +    description = "The bleeding-edge automatic duel simulator, a fork of the YGOPro client.";
> +    homepage = "https://projectignis.github.io";
> +    changelog = "https://github.com/edo9300/edopro/releases";
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [
> +      redhawk
> +    ];
> +    mainprogram = "edopro";

```
       error: evaluation aborted with the following error message: 'Failed to evaluate edopro-application-40.1.4: «unknown-meta»: has an invalid meta attrset:
         - key 'meta.mainprogram' is unrecognized; expected one of:
         ['available', 'badPlatforms', 'branch', 'broken', 'changelog', 'description', 'downloadPage', 'executables', 'homepage', 'hydraPlatforms', 'insecure', 'isBuildPythonPackage', 'isFcitxEngine', 'isGutenprint', 'isHydraChannel', 'isIbusEngine', 'knownVulnerabilities', 'license', 'longDescription', 'mainProgram', 'maintainers', 'maxSilent', 'name', 'outputsToInstall', 'pkgConfigModules', 'platforms', 'position', 'priority', 'schedulingPriority', 'sourceProvenance', 'tag', 'tests', 'timeout', 'unfree', 'unsupported', 'version']
```

https://nixos.org/manual/nixpkgs/unstable/#var-meta-mainProgram

```suggestion
    mainProgram = "edopro";
```
