From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Sat, 12 Jul 2025 01:45:00 +0000
Message-ID: <424406.rc2202230317@nixpkgs.nixlore.dev>
In-Reply-To: <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev> <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#discussion_r2202230317
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://foks.pub";
> +    description = "Federated key management and distribution system";
> +    mainProgram = "foks";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ poptart ];
> +  };

```suggestion
  meta = {
    description = "Federated key management and distribution system";
    homepage = "https://foks.pub";
    downloadPage = "https://github.com/foks-proj/go-foks";
    changelog = "https://github.com/foks-proj/go-foks/releases/tag/${src.tag}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ poptart ];
    mainProgram = "foks";
  };
```
