From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 06 Jun 2025 18:12:19 +0000
Message-ID: <414553.rc2132646293@nixpkgs.nixlore.dev>
In-Reply-To: <414553.patch.bc2d7512026c@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.patch.bc2d7512026c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2132646293
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libprotoident/package.nix b/pkgs/by-name/li/libprotoident/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "libprotoident";
> +  version = "2.0.15-2";
> +
> +  src = fetchFromGitHub {
> +    owner = "LibtraceTeam";
> +    repo = "libprotoident";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-XiZ/UqF11eeeGudNXJqtTfPn5xWvHPKPrgqV7iHii0M=";

```suggestion
    hash = "sha256-XiZ/UqF11eeeGudNXJqtTfPn5xWvHPKPrgqV7iHii0M=";
```
