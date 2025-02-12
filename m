From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add famfo; carapace-bridge: init at 1.2.3
Date: Wed, 12 Feb 2025 13:50:04 +0000
Message-ID: <380979.rc1952684080@nixpkgs.nixlore.dev>
In-Reply-To: <380979.patch.3a42b1eb90f1@nixpkgs.nixlore.dev>
References: <380979@nixpkgs.nixlore.dev> <380979.patch.3a42b1eb90f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380979#discussion_r1952684080
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/carapace-bridge/package.nix b/pkgs/by-name/ca/carapace-bridge/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Multi-shell completion bridge for carapace";
> +    homepage = "https://carapace.sh/";
> +    maintainers = with maintainers; [ famfo ];
> +    license = licenses.mit;
> +    mainProgram = "carapace-bridge";
> +  };

```suggestion
  meta = {
    description = "Multi-shell completion bridge for carapace";
    homepage = "https://carapace.sh/";
    maintainers = with lib.maintainers; [ famfo ];
    license = lib.licenses.mit;
    mainProgram = "carapace-bridge";
  };
```
