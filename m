From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lang: init at 0.3.1-alpha
Date: Wed, 22 May 2024 21:14:45 +0000
Message-ID: <313774.rc1610657857@nixpkgs.nixlore.dev>
In-Reply-To: <313774.patch.a5a479363d84@nixpkgs.nixlore.dev>
References: <313774@nixpkgs.nixlore.dev> <313774.patch.a5a479363d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313774#discussion_r1610657857
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    " --skip=tests::validity::very_complex_arithmetic";
> +
> +  meta = with lib; {
> +    description = "Programming language compiled to bash";
> +    homepage = "https://amber-lang.com";
> +    license = licenses.gpl3Plus;
> +    mainProgram = "amber";
> +    maintainers = with maintainers; [ cafkafk ];

Can you add me :)
```suggestion
    maintainers = with maintainers; [ cafkafk uncenter ];
```
