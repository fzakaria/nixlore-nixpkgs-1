From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horcrux: init at unstable-2023-09-19
Date: Tue, 30 Apr 2024 02:04:35 +0000
Message-ID: <307856.rc1584031989@nixpkgs.nixlore.dev>
In-Reply-To: <307856.patch.12b2f372c0d5@nixpkgs.nixlore.dev>
References: <307856@nixpkgs.nixlore.dev> <307856.patch.12b2f372c0d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307856#discussion_r1584031989
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/horcrux/package.nix b/pkgs/by-name/ho/horcrux/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "horcrux";
> +  version = "unstable-2023-09-19";
> +
> +  src = fetchFromGitHub {
> +    owner = "jesseduffield";
> +    repo = "horcrux";
> +    rev = "5e848abcca49a7ad359f5a24ef4ca7e0eda80889";
> +    sha256 = "sha256-YOu3qJadfyA6MKW8OFLr0pFjGMOgCGie2f8VbG79IY0=";

```suggestion
    hash = "sha256-YOu3qJadfyA6MKW8OFLr0pFjGMOgCGie2f8VbG79IY0=";
```
