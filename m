From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Sat, 19 Oct 2024 08:20:56 +0000
Message-ID: <341963.rc1807243049@nixpkgs.nixlore.dev>
In-Reply-To: <341963.patch.548563bd0e12@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.patch.548563bd0e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1807243049
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    description = "Self-hosted bookmark manager";
> +    homepage = "https://github.com/sissbruecker/linkding";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ l0b0 ];

```suggestion
    maintainers = with lib.maintainers; [ l0b0 ];
```
