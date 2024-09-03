From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sig: init at 0.1.3
Date: Tue, 03 Sep 2024 11:55:25 +0000
Message-ID: <336927.rc1741926689@nixpkgs.nixlore.dev>
In-Reply-To: <336927.patch.46e1ee990c97@nixpkgs.nixlore.dev>
References: <336927@nixpkgs.nixlore.dev> <336927.patch.46e1ee990c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336927#discussion_r1741926689
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sig/package.nix b/pkgs/by-name/si/sig/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Interactive grep (for streaming)";
> +    homepage = "https://github.com/ynqa/sig";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ qaidvoid ];
> +    mainProgram = "sig";
> +  };

```suggestion
  meta = {
    description = "Interactive grep (for streaming)";
    homepage = "https://github.com/ynqa/sig";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ qaidvoid ];
    mainProgram = "sig";
  };
```
