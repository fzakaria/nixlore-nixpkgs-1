From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 06 Jun 2025 18:10:34 +0000
Message-ID: <414553.rc2132644141@nixpkgs.nixlore.dev>
In-Reply-To: <414553.patch.1fc7dddb9af2@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.patch.1fc7dddb9af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2132644141
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libflowmanager/package.nix b/pkgs/by-name/li/libflowmanager/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "libflowmanager";
> +  version = "3.0.0-3";
> +
> +  src = fetchFromGitHub {
> +    owner = "LibtraceTeam";
> +    repo = "libflowmanager";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-lQo8F4w+tu0DZgt0pnbEpwcL6buVbAuFoxtwGFXuGX4";

```suggestion
    hash = "sha256-lQo8F4w+tu0DZgt0pnbEpwcL6buVbAuFoxtwGFXuGX4";
```
