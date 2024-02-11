From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smag: init at 0.7.0
Date: Sun, 11 Feb 2024 16:55:24 +0000
Message-ID: <279190.rc1485628689@nixpkgs.nixlore.dev>
In-Reply-To: <279190.patch.44b93955d8c8@nixpkgs.nixlore.dev>
References: <279190@nixpkgs.nixlore.dev> <279190.patch.44b93955d8c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279190#discussion_r1485628689
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smag/package.nix b/pkgs/by-name/sm/smag/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    description = "Easily create graphs from cli commands and view them in the terminal";
> +    longDescription = ''
> +      Easily create graphs from cli commands and view them in the terminal.
> +      Like the watch command but with a graph of the output.
> +    '';
> +    homepage = "https://github.com/aantn/smag";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ zebreus ];

```suggestion
    license = licenses.mit;
    mainProgram = "smag";
    maintainers = with maintainers; [ zebreus ];
```
