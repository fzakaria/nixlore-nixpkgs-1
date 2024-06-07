From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metal-stack-metalctl: init at 0.16.2
Date: Fri, 07 Jun 2024 19:18:22 +0000
Message-ID: <316080.rc1631603635@nixpkgs.nixlore.dev>
In-Reply-To: <316080.patch.daf5cd3e99e3@nixpkgs.nixlore.dev>
References: <316080@nixpkgs.nixlore.dev> <316080.patch.daf5cd3e99e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316080#discussion_r1631603635
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metal-stack-metalctl/package.nix b/pkgs/by-name/me/metal-stack-metalctl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Command-line client for metal-stack.io";
> +    homepage = "https://github.com/metal-stack/metalctl";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ tlinden ];
> +    mainProgram = "metalctl";

```suggestion
    license = lib.licenses.mit;
    mainProgram = "metalctl";
    maintainers = with lib.maintainers; [ tlinden ];
```
