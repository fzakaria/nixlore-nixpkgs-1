From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Thu, 12 Sep 2024 08:40:54 +0000
Message-ID: <321599.rc1756411683@nixpkgs.nixlore.dev>
In-Reply-To: <321599.patch.0aded5b759aa@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.patch.0aded5b759aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1756411683
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    ''
> +    + ''
> +      export PATH=$PATH:$out/bin
> +      installShellCompletion --cmd bleep \
> +        --bash <(bleep install-tab-completions-bash --stdout) \
> +        --zsh <(bleep install-tab-completions-zsh --stdout) \
> +    '';
> +

```suggestion

passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
    
```
If you want you could add something like this as a (very basic) test. (just remember to also add `testers` on top)
