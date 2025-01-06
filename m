From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inori: init at 0.2.1
Date: Mon, 06 Jan 2025 17:15:37 +0000
Message-ID: <371494.rc1904423576@nixpkgs.nixlore.dev>
In-Reply-To: <371494.patch.0a7c2914aa20@nixpkgs.nixlore.dev>
References: <371494@nixpkgs.nixlore.dev> <371494.patch.0a7c2914aa20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371494#discussion_r1904423576
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inori/package.nix b/pkgs/by-name/in/inori/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "inori";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "eshrh";
> +    repo = "inori";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
