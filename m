From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displayplacer: init at 1.4.0
Date: Tue, 21 Jan 2025 18:27:35 +0000
Message-ID: <375601.rc1924194847@nixpkgs.nixlore.dev>
In-Reply-To: <375601.patch.e39bdd259885@nixpkgs.nixlore.dev>
References: <375601@nixpkgs.nixlore.dev> <375601.patch.e39bdd259885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375601#discussion_r1924194847
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/displayplacer/package.nix b/pkgs/by-name/di/displayplacer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "displayplacer";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jakehilborn";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-BYq8lrS8yE9ARCdAvZxiuC/2vRv6uha++WwKfM37gC0=";

```suggestion
    repo = "displayplacer";
    tag = "v${finalAttrs.version}";
    hash = "sha256-BYq8lrS8yE9ARCdAvZxiuC/2vRv6uha++WwKfM37gC0=";
```
