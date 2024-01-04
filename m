From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espresso: init at 2.4
Date: Thu, 04 Jan 2024 01:47:03 +0000
Message-ID: <272597.rc1441184729@nixpkgs.nixlore.dev>
In-Reply-To: <272597.patch.7ebba977b0bb@nixpkgs.nixlore.dev>
References: <272597@nixpkgs.nixlore.dev> <272597.patch.7ebba977b0bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272597#discussion_r1441184729
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/espresso/package.nix b/pkgs/by-name/es/espresso/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      represent an advance in both speed and optimality of solution in
> +      heuristic Boolean minimization.
> +    '';
> +    homepage = "https://github.com/chipsalliance/espresso";
> +    maintainers = with maintainers;[ pineapplehunter ];
> +    mainProgram = "espresso";
> +    platforms = lib.platforms.all;
> +    sourceProvenance = with lib.sourceTypes;[ fromSource ];

No need to mark sourceProvenance explicitly for source builds.
```suggestion
```
