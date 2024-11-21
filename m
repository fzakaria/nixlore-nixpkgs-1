From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passepartui: init at 0.1.3
Date: Thu, 21 Nov 2024 12:52:31 +0000
Message-ID: <357156.rc1852003733@nixpkgs.nixlore.dev>
In-Reply-To: <357156.patch.6ead5e70c054@nixpkgs.nixlore.dev>
References: <357156@nixpkgs.nixlore.dev> <357156.patch.6ead5e70c054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357156#discussion_r1852003733
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passepartui/package.nix b/pkgs/by-name/pa/passepartui/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cargoHash = "sha256-/lgEQ6PmHagt8TlGUV2A95MbV8IQzUwyQ/UkoaGIVHE=";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "TUI for pass";

```suggestion
    description = "TUI for pass, the standard unix password manager";
```
