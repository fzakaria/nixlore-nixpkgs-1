From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ni: init at 23.3.1
Date: Tue, 18 Feb 2025 17:02:10 +0000
Message-ID: <383088.rc1960151997@nixpkgs.nixlore.dev>
In-Reply-To: <383088.patch.828179d1ce77@nixpkgs.nixlore.dev>
References: <383088@nixpkgs.nixlore.dev> <383088.patch.828179d1ce77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383088#discussion_r1960151997
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ni/package.nix b/pkgs/by-name/ni/ni/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Use the right package manager";
> +    homepage = "https://github.com/antfu-collective/ni";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
> +  };

```suggestion
    mainProgram = "ni";
  };
```

Since `bin/ni` exists
