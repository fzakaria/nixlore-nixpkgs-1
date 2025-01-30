From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Thu, 30 Jan 2025 20:58:51 +0000
Message-ID: <378105.rc1936291371@nixpkgs.nixlore.dev>
In-Reply-To: <378105.r2585023941@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev> <378105.r2585023941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#discussion_r1936291371
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/snarkvm/default.nix b/pkgs/applications/blockchains/snarkvm/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "snarkVM";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ProvableHQ";
> +    repo = pname;
> +    rev = "v{$version}";
> +    sha256 = "sha256-U0ni6KulKl+DLUgWGl7Qy5NHahuu3wrmPxbnJApuchw=";

```suggestion
    hash = "sha256-U0ni6KulKl+DLUgWGl7Qy5NHahuu3wrmPxbnJApuchw=";
```
