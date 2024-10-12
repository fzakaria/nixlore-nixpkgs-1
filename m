From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shdotenv: init at 0.14.0
Date: Sat, 12 Oct 2024 23:04:09 +0000
Message-ID: <348161.rc1797812482@nixpkgs.nixlore.dev>
In-Reply-To: <348161.patch.d2dedd3c316b@nixpkgs.nixlore.dev>
References: <348161@nixpkgs.nixlore.dev> <348161.patch.d2dedd3c316b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348161#discussion_r1797812482
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shdotenv/package.nix b/pkgs/by-name/sh/shdotenv/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    description = "Dotenv for shells with support for POSIX-compliant and multiple .env file syntax";
> +    homepage = "https://github.com/ko1nksm/shdotenv";
> +    license = licenses.mit;
> +    sourceProvenance = [ sourceTypes.fromSource ];
> +    maintainers = with maintainers; [ hadrienmp ];
> +    mainProgram = "shdotenv";
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "Dotenv for shells with support for POSIX-compliant and multiple .env file syntax";
    homepage = "https://github.com/ko1nksm/shdotenv";
    license = lib.licenses.mit;
    sourceProvenance = [ lib.sourceTypes.fromSource ];
    maintainers = with lib.maintainers; [ hadrienmp ];
    mainProgram = "shdotenv";
    platforms = lib.platforms.all;
  };
```
See #208242
