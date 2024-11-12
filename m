From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-shell: init at 0.2.2
Date: Tue, 12 Nov 2024 11:43:36 +0000
Message-ID: <355193.rc1837961589@nixpkgs.nixlore.dev>
In-Reply-To: <355193.patch.fe7142ef013a@nixpkgs.nixlore.dev>
References: <355193@nixpkgs.nixlore.dev> <355193.patch.fe7142ef013a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355193#discussion_r1837961589
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-shell/package.nix b/pkgs/by-name/aw/aws-shell/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/awslabs/aws-shell";
> +    description = "Integrated shell for working with the AWS CLI";
> +    platforms = lib.platforms.unix;
> +    license = lib.licenses.apsl20;

```suggestion
    license = lib.licenses.asl20;
```
```nix
nix-repl> lib.licenses.apsl20.fullName
"Apple Public Source License 2.0"

nix-repl> lib.licenses.asl20.fullName  
"Apache License 2.0"
```
