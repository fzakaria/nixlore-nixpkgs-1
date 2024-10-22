From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angular-language-server: init at 18.2.0
Date: Tue, 22 Oct 2024 02:09:58 +0000
Message-ID: <350257.rc1809746618@nixpkgs.nixlore.dev>
In-Reply-To: <350257.rc1809330341@nixpkgs.nixlore.dev>
References: <350257@nixpkgs.nixlore.dev> <350257.rc1809330341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350257#discussion_r1809746618
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server-bin/package.nix b/pkgs/by-name/an/angular-language-server-bin/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    });
> +  };
> +
> +  meta = {
> +    description = "LSP for angular completions, AOT diagnostic, quick info and go to definitions";
> +    homepage = "https://github.com/angular/vscode-ng-language-service";
> +    changelog = "https://github.com/angular/vscode-ng-language-service/blob/${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.mit;

@SuperSandro2000 I don't know either. I put MIT because the nodejs package lists it as MIT as well: https://www.npmjs.com/package/@angular/language-server.
