From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init MultiQC at 1.23
Date: Sun, 04 Aug 2024 15:11:43 +0000
Message-ID: <284361.rc1703252064@nixpkgs.nixlore.dev>
In-Reply-To: <284361.patch.b07ec5941f3d@nixpkgs.nixlore.dev>
References: <284361@nixpkgs.nixlore.dev> <284361.patch.b07ec5941f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284361#discussion_r1703252064
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/multiqc/default.nix b/pkgs/development/python-modules/multiqc/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +      MultiQC can also easily parse data from custom scripts, if correctly formatted / configured - a feature called [Custom Content](https://multiqc.info/docs/custom_content/).
> +
> +      More modules are being written all of the time. Please suggest any ideas as a new
> +      [issue](https://github.com/MultiQC/MultiQC/issues) _(please include example log files)_.
> +    '';
> +    homepage = "https://github.com/MultiQC/MultiQC";
> +    changelog = "https://github.com/MultiQC/MultiQC/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Only;
```
