From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] play: init at 0.3.5
Date: Tue, 28 Jan 2025 08:14:17 +0000
Message-ID: <377500.rc1931702567@nixpkgs.nixlore.dev>
In-Reply-To: <377500.patch.d9e7fc09f3a8@nixpkgs.nixlore.dev>
References: <377500@nixpkgs.nixlore.dev> <377500.patch.d9e7fc09f3a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377500#discussion_r1931702567
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/play/package.nix b/pkgs/by-name/pl/play/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "TUI playground for programs like grep, sed and awk";
> +    homepage = "https://github.com/paololazzari/play";

```suggestion
    homepage = "https://github.com/paololazzari/play";
    changelog = "https://github.com/paololazzari/play/releases/tag/v${version}";
```
