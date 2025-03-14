From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Fri, 14 Mar 2025 12:09:45 +0000
Message-ID: <389585.rc1995441437@nixpkgs.nixlore.dev>
In-Reply-To: <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1995441437
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
> @@ -0,0 +1,273 @@
> [...]
> +                    ):
> +                        print(f"Compatible version found: {candidate_version}")
> +                        return candidate_version
> +                    else:
> +                        print(
> +                            f"Version {candidate_version} is not compatible with VSCode {self.target_vscode_version} (constraint:       {engine_version_constraint})."
> +                        )
> +                        continue

```suggestion

                    print(
                        f"Version {candidate_version} is not compatible with VSCode {self.target_vscode_version} (constraint:       {engine_version_constraint})."
                    )
                    continue
```
