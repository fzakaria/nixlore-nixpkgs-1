From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sev-snp-measure: init at 0.0.9
Date: Sat, 13 Apr 2024 20:50:32 +0000
Message-ID: <303158.rc1564248854@nixpkgs.nixlore.dev>
In-Reply-To: <303158.patch.2cb59d78d359@nixpkgs.nixlore.dev>
References: <303158@nixpkgs.nixlore.dev> <303158.patch.2cb59d78d359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303158#discussion_r1564248854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sev-snp-measure/default.nix b/pkgs/development/python-modules/sev-snp-measure/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  meta = {
> +    description = "Calculate AMD SEV/SEV-ES/SEV-SNP measurement for confidential computing";
> +    homepage = "https://github.com/virtee/sev-snp-measure";
> +    changelog = "https://github.com/virtee/sev-snp-measure/releases/tag/v${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ msanft ];
> +    mainProgram = "sev-snp-measure";
> +    platforms = lib.platforms.unix;

```suggestion
```
buildPythonPackage already sets this and we should not repeat the same value
