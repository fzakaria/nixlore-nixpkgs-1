From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-plz: init at 0.3.72
Date: Wed, 17 Apr 2024 11:24:43 +0000
Message-ID: <304735.rc1568686139@nixpkgs.nixlore.dev>
In-Reply-To: <304735.patch.f85f6e2a9816@nixpkgs.nixlore.dev>
References: <304735@nixpkgs.nixlore.dev> <304735.patch.f85f6e2a9816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304735#discussion_r1568686139
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/release-plz/package.nix b/pkgs/by-name/re/release-plz/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +      --zsh <($out/bin/${meta.mainProgram} generate-completions zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "Publish Rust crates from CI with a Release PR";
> +    homepage = "https://release-plz.ieni.dev";
> +    license = with lib.licenses; [ asl20 mit ];
> +    maintainers = with maintainers; [ dannixon ];

```suggestion
    maintainers = with lib.maintainers; [ dannixon ];
```
