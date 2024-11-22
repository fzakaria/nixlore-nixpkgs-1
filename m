From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Fri, 22 Nov 2024 09:24:06 +0000
Message-ID: <357946.rc1853591270@nixpkgs.nixlore.dev>
In-Reply-To: <357946.patch.711a9c34957f@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.patch.711a9c34957f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1853591270
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phase/package.nix b/pkgs/by-name/ph/phase/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    longDescription = ''
> +      Open source secret management platform enabling development teams to store, 
> +      organize and deploy application secrets across different environments with 
> +      end-to-end encryption, version control integration and fine-grained access controls'';
> +    homepage = "https://phase.dev";
> +    changelog = "https://github.com/phasehq/cli/releases/tag/v${version}";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ nimish ];

```suggestion
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ nimish ];
```
