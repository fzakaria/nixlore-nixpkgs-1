From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nph: init at 0.6.0
Date: Fri, 02 Aug 2024 14:48:53 +0000
Message-ID: <331761.rc1701956308@nixpkgs.nixlore.dev>
In-Reply-To: <331761.patch.d632bcd61e92@nixpkgs.nixlore.dev>
References: <331761@nixpkgs.nixlore.dev> <331761.patch.d632bcd61e92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331761#discussion_r1701956308
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/nph/package.nix b/pkgs/by-name/np/nph/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Opinionated code formatter for Nim";
> +    homepage = "https://github.com/arnetheduck/nph";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +    platforms = lib.platforms.unix;

```suggestion
```
see no reason for this line
