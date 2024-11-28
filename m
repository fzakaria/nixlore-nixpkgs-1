From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elia: init at 1.10.0
Date: Thu, 28 Nov 2024 18:01:32 +0000
Message-ID: <357585.rc1862562074@nixpkgs.nixlore.dev>
In-Reply-To: <357585.patch.090219b410de@nixpkgs.nixlore.dev>
References: <357585@nixpkgs.nixlore.dev> <357585.patch.090219b410de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357585#discussion_r1862562074
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elia/package.nix b/pkgs/by-name/el/elia/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with lib; {
> +    description = "Snappy, keyboard-centric terminal user interface for interacting with large language models";
> +    homepage = "https://github.com/darrenburns/elia";
> +    changelog = "https://github.com/darrenburns/elia/releases/tag/${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ daru-san ];
> +    mainProgram = "elia";
> +  };

```suggestion
  meta = {
    description = "Snappy, keyboard-centric terminal user interface for interacting with large language models";
    homepage = "https://github.com/darrenburns/elia";
    changelog = "https://github.com/darrenburns/elia/releases/tag/${version}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ daru-san ];
    mainProgram = "elia";
  };
```
