From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexical: init at 0.5.2
Date: Tue, 02 Apr 2024 02:31:27 +0000
Message-ID: <300802.rc1547063392@nixpkgs.nixlore.dev>
In-Reply-To: <300802.patch.086be0c0aebf@nixpkgs.nixlore.dev>
References: <300802@nixpkgs.nixlore.dev> <300802.patch.086be0c0aebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300802#discussion_r1547063392
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lexical/package.nix b/pkgs/by-name/le/lexical/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Lexical is a next-generation elixir language server";
> +    homepage = "https://github.com/lexical-lsp/lexical";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ GaetanLepage ];
> +    mainProgram = "lexical";
> +    platforms = platforms.all;

```suggestion
    platforms = beamPackages.erlang.meta.platforms;
```
