From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lockbook: init at 0.9.15
Date: Tue, 26 Nov 2024 18:45:32 +0000
Message-ID: <358794.rc1859072826@nixpkgs.nixlore.dev>
In-Reply-To: <358794.patch.9b0e7e5e504f@nixpkgs.nixlore.dev>
References: <358794@nixpkgs.nixlore.dev> <358794.patch.9b0e7e5e504f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358794#discussion_r1859072826
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook/package.nix b/pkgs/by-name/lo/lockbook/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  cargoBuildFlags = [
> +    "--package"
> +    "lockbook-cli"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +     installShellCompletion --bash --name lockbook.bash <($out/bin/lockbook completions bash)

```suggestion
    installShellCompletion --bash --name lockbook.bash <($out/bin/lockbook completions bash)
```
