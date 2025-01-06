From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quran-companion: init at 1.3.2
Date: Mon, 06 Jan 2025 18:14:54 +0000
Message-ID: <369912.rc1904481364@nixpkgs.nixlore.dev>
In-Reply-To: <369912.r2532701157@nixpkgs.nixlore.dev>
References: <369912@nixpkgs.nixlore.dev> <369912.r2532701157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369912#discussion_r1904481364
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/quran-companion/default.nix b/pkgs/applications/misc/quran-companion/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "quran-companion";
> +  version = "1.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "0xzer0x";
> +    repo = "${pname}";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
