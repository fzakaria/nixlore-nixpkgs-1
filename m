From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt: init at v0.4.2
Date: Thu, 02 May 2024 16:46:57 +0000
Message-ID: <308015.rc1587963111@nixpkgs.nixlore.dev>
In-Reply-To: <308015.patch.5a92bab5eb8a@nixpkgs.nixlore.dev>
References: <308015@nixpkgs.nixlore.dev> <308015.patch.5a92bab5eb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308015#discussion_r1587963111
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt/package.nix b/pkgs/by-name/tt/tt/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    '';
> +
> +  meta = {
> +    description = "Typing test in the terminal written in Go";
> +    homepage = "https://github.com/lemnos/tt";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ vinetos ];
> +    mainProgram = "tt";

Meta attributes could be sorted alphabetically
```suggestion
    mainProgram = "tt";
    maintainers = with lib.maintainers; [ vinetos ];
```
