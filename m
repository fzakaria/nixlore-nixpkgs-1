From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Thu, 30 Jan 2025 20:56:07 +0000
Message-ID: <378105.rc1936286997@nixpkgs.nixlore.dev>
In-Reply-To: <378105.r2585023941@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev> <378105.r2585023941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#discussion_r1936286997
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/leo/default.nix b/pkgs/development/interpreters/leo/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Leo is a functional, statically-typed programming language built for writing private applications.";
> +    homepage = "https://github.com/ProvableHQ/leo";
> +    maintainers = [ ];
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;
> +  };

```suggestion
  meta = {
    description = "Functional, statically-typed programming language built for writing private applications";
    homepage = "https://github.com/ProvableHQ/leo";
    maintainers = [ ];
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.unix;
  };
```

Also, please add yourself to the maintainers list
