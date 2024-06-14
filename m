From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml-sort: init at 0.23.1
Date: Fri, 14 Jun 2024 14:41:06 +0000
Message-ID: <319793.rc1639936032@nixpkgs.nixlore.dev>
In-Reply-To: <319793.patch.6a8f3db202b8@nixpkgs.nixlore.dev>
References: <319793@nixpkgs.nixlore.dev> <319793.patch.6a8f3db202b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319793#discussion_r1639936032
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml-sort/package.nix b/pkgs/by-name/to/toml-sort/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    substituteInPlace "tests/test_cli.py" \
> +      --replace-fail "toml-sort" "$out/bin/toml-sort"
> +  '';
> +
> +  meta = {
> +    mainProgram = "toml-sort";
> +    homepage = "https://github.com/pappasam/toml-sort";
> +    description = "Toml sorting library";

```suggestion
    description = "A command line utility to sort and format your toml files";
```

Since we are not using it as a library here
