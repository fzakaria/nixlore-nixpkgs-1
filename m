From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazymc: init at 0.2.10
Date: Mon, 30 Oct 2023 13:57:23 +0000
Message-ID: <263005.rc1376266754@nixpkgs.nixlore.dev>
In-Reply-To: <263005.patch.1345ba6cd283@nixpkgs.nixlore.dev>
References: <263005@nixpkgs.nixlore.dev> <263005.patch.1345ba6cd283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263005#discussion_r1376266754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazymc/package.nix b/pkgs/by-name/la/lazymc/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Remote wake-up daemon for minecraft servers";
> +    homepage = "https://github.com/timvisee/lazymc";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ h7x4 dandellion ];
> +    platforms = platforms.unix;

```suggestion
```
that's the default for buildRustPackage
