From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: init at 0.1.5
Date: Thu, 26 Jun 2025 12:18:22 +0000
Message-ID: <419945.rc2168930220@nixpkgs.nixlore.dev>
In-Reply-To: <419945.patch.483bcbc861f0@nixpkgs.nixlore.dev>
References: <419945@nixpkgs.nixlore.dev> <419945.patch.483bcbc861f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419945#discussion_r2168930220
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +}:
> +
> +let
> +  pname = "gemini-cli";
> +  version = "0.1.5";
> +in
> +buildNpmPackage {
> +  inherit pname version;

```suggestion
buildNpmPackage {
  pname = "gemini-cli";
  version = "0.1.5";
```
