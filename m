From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-cli: init at 2.0.3
Date: Sun, 06 Apr 2025 03:42:14 +0000
Message-ID: <396467.rc2030027309@nixpkgs.nixlore.dev>
In-Reply-To: <396467.rc2030023966@nixpkgs.nixlore.dev>
References: <396467@nixpkgs.nixlore.dev> <396467.rc2030023966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396467#discussion_r2030027309
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-cli/package.nix b/pkgs/by-name/mo/mongodb-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --bash <($out/bin/mongocli completion bash) \
> +      --fish <($out/bin/mongocli completion fish) \
> +      --zsh <($out/bin/mongocli completion zsh)
> +  '';
> +
> +  meta = {
> +    description = "MongoDB CLI enable you to manage your MongoDB via ops manager and cloud manager";
> +    homepage = "https://github.com/mongodb/mongodb-cli";

We could add:
```
changelog = "https://www.mongodb.com/docs/mongocli/current/release-notes/#mongodb-cli-${version}";
```

https://www.mongodb.com/docs/mongocli/current/release-notes/#mongodb-cli-2.0.3
