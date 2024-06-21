From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] concord: init at 2.2.1
Date: Fri, 21 Jun 2024 14:08:57 +0000
Message-ID: <321523.rc1649019242@nixpkgs.nixlore.dev>
In-Reply-To: <321523.patch.61b9cbba76da@nixpkgs.nixlore.dev>
References: <321523@nixpkgs.nixlore.dev> <321523.patch.61b9cbba76da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321523#discussion_r1649019242
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord/package.nix b/pkgs/by-name/co/concord/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  buildInputs = [ curl ];
> +
> +  meta = {
> +    description = "A Discord API wrapper library made in C";
> +    homepage = "https://cogmasters.github.io/concord/";
> +    changelog = "https://github.com/Cogmasters/concord/releases/tag/v${finalAttrs.version}";
> +    license = with lib.licenses; [ mit ];

```suggestion
    license = lib.licenses.mit;
```
