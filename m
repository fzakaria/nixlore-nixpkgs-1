From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 19 Jul 2024 21:20:19 +0000
Message-ID: <328519.rc1684988537@nixpkgs.nixlore.dev>
In-Reply-To: <328519.r2189282411@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.r2189282411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1684988537
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/go.nix b/pkgs/by-name/en/encore/go.nix
> @@ -0,0 +1,87 @@
> [...]
> +  meta = with lib; {
> +    description = "Encore's rolling fork of Go with added automatic tracing & instrumentation";
> +    homepage = "https://encore.dev";
> +    maintainers = with maintainers; [ luisnquin ];
> +    platforms = platforms.linux;
> +    mainProgram = "go-encore";
> +  };
> +}

Close the parenthesis on the `mkDerivation` line as suggested above:
```suggestion
})
```
