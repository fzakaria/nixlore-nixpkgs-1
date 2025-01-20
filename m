From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goverter: init at 1.7.0
Date: Mon, 20 Jan 2025 22:18:54 +0000
Message-ID: <375368.rc1922881774@nixpkgs.nixlore.dev>
In-Reply-To: <375368.patch.79ecd7eca4a7@nixpkgs.nixlore.dev>
References: <375368@nixpkgs.nixlore.dev> <375368.patch.79ecd7eca4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375368#discussion_r1922881774
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goverter/package.nix b/pkgs/by-name/go/goverter/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  subPackages = [ "cmd/goverter" ];
> +
> +  meta = with lib; {
> +    license = licenses.mit;
> +    description = "Generate type-safe Go converters by defining function signatures.";
> +    homepage = "https://github.com/jmattheis/goverter";
> +    maintainers = with maintainers; [ krostar ];
> +  };

```suggestion
  meta = {
    description = "Generate type-safe Go converters by defining function signatures.";
    homepage = "https://github.com/jmattheis/goverter";
    changelog = "https://goverter.jmattheis.de/changelog";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ krostar ];
    mainProgram = "goverter";
  };
```
