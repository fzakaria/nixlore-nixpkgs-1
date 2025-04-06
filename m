From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-cli: init at 2.0.3
Date: Sun, 06 Apr 2025 03:18:33 +0000
Message-ID: <396467.rc2030024113@nixpkgs.nixlore.dev>
In-Reply-To: <396467.patch.633b315250eb@nixpkgs.nixlore.dev>
References: <396467@nixpkgs.nixlore.dev> <396467.patch.633b315250eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396467#discussion_r2030024113
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-cli/package.nix b/pkgs/by-name/mo/mongodb-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --zsh <($out/bin/mongocli completion zsh)
> +  '';
> +
> +  meta = {
> +    description = "MongoDB CLI enable you to manage your MongoDB via ops manager and cloud manager";
> +    homepage = "https://github.com/mongodb/mongodb-cli";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ iamanaws ];

nit:
```
maintainers = [ lib.maintainers.iamanaws ];
```
looks much nicer imo
