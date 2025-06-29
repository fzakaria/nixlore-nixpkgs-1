From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] atar: init at 0.1.25
Date: Sun, 29 Jun 2025 14:49:07 +0000
Message-ID: <420955.rc2173784930@nixpkgs.nixlore.dev>
In-Reply-To: <420955.patch.f1f5aea77499@nixpkgs.nixlore.dev>
References: <420955@nixpkgs.nixlore.dev> <420955.patch.f1f5aea77499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420955#discussion_r2173784930
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atar/package.nix b/pkgs/by-name/at/atar/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Ephemeral Terraform runner that applies a configuration on start, displays output variables, and automatically destroys all resources on exit or failure";
> +    homepage = "https://github.com/x71c9/atar";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ x71c9 ];
> +    mainProgram = "atar";
> +  };

```suggestion
  meta = {
    description = "Ephemeral Terraform runner that applies a configuration on start, displays output variables, and automatically destroys all resources on exit or failure";
    homepage = "https://github.com/x71c9/atar";
    # license = licenses.mit;
    maintainers = with lib.maintainers; [ x71c9 ];
    mainProgram = "atar";
  };
```
