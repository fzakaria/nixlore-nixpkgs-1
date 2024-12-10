From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenere: init at 0.11.2
Date: Tue, 10 Dec 2024 12:57:11 +0000
Message-ID: <363556.rc1878049347@nixpkgs.nixlore.dev>
In-Reply-To: <363556.patch.f6e3bac0a018@nixpkgs.nixlore.dev>
References: <363556@nixpkgs.nixlore.dev> <363556.patch.f6e3bac0a018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363556#discussion_r1878049347
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenere/package.nix b/pkgs/by-name/te/tenere/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  cargoHash = "sha256-u6QCs3RaLeRoVfhRzUG7wwx7kd0O3KyiC5vhZ3mE7UM=";
> +
> +  requiredSystemFeatures = [ "big-parallel" ]; # for fat LTO from upstream
> +
> +  meta = {
> +    description = "Terminal interface for large language models (LLMs)";
> +    homepage = "https://github.com/pythops/tenere";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```

https://github.com/pythops/tenere/blob/0f3181ab23066aa69aa4fec387a7e16578078179/Cargo.toml#L5
https://github.com/pythops/tenere/blob/0f3181ab23066aa69aa4fec387a7e16578078179/README.md?plain=1#L299
