From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-macos: init at 1.29.2-2
Date: Mon, 12 May 2025 11:30:45 +0000
Message-ID: <405434.rc2084474249@nixpkgs.nixlore.dev>
In-Reply-To: <405434.patch.7507c4643dcc@nixpkgs.nixlore.dev>
References: <405434@nixpkgs.nixlore.dev> <405434.patch.7507c4643dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405434#discussion_r2084474249
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncthing-macos/package.nix b/pkgs/by-name/sy/syncthing-macos/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Official frugal and native macOS Syncthing application bundle";
> +    homepage = "https://github.com/syncthing/syncthing-macos";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Enzime ];

```suggestion
    maintainers = with lib.maintainers; [ Enzime ];
    hydraPlatforms = [ ]; # no building required
```
