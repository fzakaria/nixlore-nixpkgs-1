From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gefyra: init at 2.3.1
Date: Sun, 20 Apr 2025 02:03:25 +0000
Message-ID: <400103.rc2051616137@nixpkgs.nixlore.dev>
In-Reply-To: <400103.patch.b3383412b09e@nixpkgs.nixlore.dev>
References: <400103@nixpkgs.nixlore.dev> <400103.patch.b3383412b09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400103#discussion_r2051616137
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gefyra/package.nix b/pkgs/by-name/ge/gefyra/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +          kubectl
> +        ]
> +      }
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tool to connect local containers to kubernetes clusters";
> +    homepage = "https://gefyra.dev";

```suggestion
    homepage = "https://gefyra.dev";
    downloadPage = "https://github.com/gefyrahq/gefyra";
```
