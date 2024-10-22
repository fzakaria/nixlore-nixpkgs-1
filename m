From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.wandb: 0.16.0 -> 0.18.5
Date: Tue, 22 Oct 2024 15:55:33 +0000
Message-ID: <350098.rc1810997354@nixpkgs.nixlore.dev>
In-Reply-To: <350098.patch.d92fb02eb726@nixpkgs.nixlore.dev>
References: <350098@nixpkgs.nixlore.dev> <350098.patch.d92fb02eb726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350098#discussion_r1810997354
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -1,322 +1,324 @@
> [...]
> +      # Require docker
> +      "test_get_requirements_section_pyproject"
> +      "test_local_custom_env"
> +      "test_local_custom_port"
> +      "test_local_default"
> +
> +      # Expects python binary to be named `python3` but nix provides `python3.12`
> +      # AssertionError: assert ['python3.12', 'main.py'] == ['python3', 'main.py']

```
❯ ns -p python312
[nix-shell:~]$ which python3
/nix/store/ybnf7k6i9p244bbhsbxizqk65z58cwyr-python3-3.12.6/bin/python3
```
perhaps I'm missing something here?
