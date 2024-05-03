From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonplus: init at 0.4.9
Date: Fri, 03 May 2024 07:45:37 +0000
Message-ID: <296126.rc1588856208@nixpkgs.nixlore.dev>
In-Reply-To: <296126.patch.933a4dcedcac@nixpkgs.nixlore.dev>
References: <296126@nixpkgs.nixlore.dev> <296126.patch.933a4dcedcac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296126#discussion_r1588856208
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonplus/package.nix b/pkgs/by-name/pr/protonplus/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    mainProgram = "com.vysp3r.ProtonPlus";
> +    description = "A simple Wine and Proton-based compatibility tools manager";
> +    homepage = "https://github.com/Vysp3r/ProtonPlus";
> +    changelog = "https://github.com/Vysp3r/ProtonPlus/releases/tag/v${finalAttrs.version}";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```

or `gpl3Plus`
