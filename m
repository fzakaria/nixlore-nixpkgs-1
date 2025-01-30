From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Thu, 30 Jan 2025 20:54:21 +0000
Message-ID: <378105.rc1936278501@nixpkgs.nixlore.dev>
In-Reply-To: <378105.r2585023941@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev> <378105.r2585023941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#discussion_r1936278501
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/leo/default.nix b/pkgs/development/interpreters/leo/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "leo";
> +  version = "2.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ProvableHQ";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
