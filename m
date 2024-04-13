From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyclonedx-cli: init at 0.25.0; sbom-utility: init at 0.15.0
Date: Sat, 13 Apr 2024 19:48:55 +0000
Message-ID: <299753.rc1564221312@nixpkgs.nixlore.dev>
In-Reply-To: <299753.patch.135451e977bb@nixpkgs.nixlore.dev>
References: <299753@nixpkgs.nixlore.dev> <299753.patch.135451e977bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299753#discussion_r1564221312
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbom-utility/package.nix b/pkgs/by-name/sb/sbom-utility/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule rec {
> +  pname = "sbom-utility";
> +  version = "0.15.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "CycloneDX";
> +    repo = "${pname}";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
