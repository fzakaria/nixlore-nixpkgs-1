From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grpc-stubs: init at 1.53.0.5
Date: Sat, 26 Apr 2025 15:57:52 +0000
Message-ID: <401836.rc2061414827@nixpkgs.nixlore.dev>
In-Reply-To: <401836.patch.c912397902c7@nixpkgs.nixlore.dev>
References: <401836@nixpkgs.nixlore.dev> <401836.patch.c912397902c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401836#discussion_r2061414827
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpc-stubs/default.nix b/pkgs/development/python-modules/grpc-stubs/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "grpc-stubs";
> +  version = "1.53.0.5";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "shabbyrobe";
> +    repo = "grpc-stubs";
> +    rev = version;

My bad, was supposed to be `tag` (which replace `rev` when a tag exists)
I think we are good after this one

```suggestion
    tag = version;
```
