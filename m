From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginko: init at 0.0.8
Date: Mon, 17 Feb 2025 13:18:20 +0000
Message-ID: <382791.rc1958226053@nixpkgs.nixlore.dev>
In-Reply-To: <382791.patch.0270ce345450@nixpkgs.nixlore.dev>
References: <382791@nixpkgs.nixlore.dev> <382791.patch.0270ce345450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382791#discussion_r1958226053
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/ginko/package.nix b/pkgs/by-name/gi/ginko/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-7VwvFDjwUZechUrkxnXPFN6aMkr9KJkV81rpOZJHr8E=";
> +
> +  meta = {
> +    description = "A device-tree source parser, analyzer and language server.";
> +    maintainers = [ lib.maintainers.fredeb ];
> +    license = lib.licenses.mit;
> +    homepage = "https://github.com/Schottkyc137/ginko";

```suggestion
    homepage = "https://github.com/Schottkyc137/ginko";
    changelog = "https://github.com/Schottkyc137/ginko/releases/tag/v${version}/CHANGELOG.md";
```
