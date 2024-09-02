From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heliocron: init at 0.8.1
Date: Mon, 02 Sep 2024 05:19:11 +0000
Message-ID: <338936.rc1740336172@nixpkgs.nixlore.dev>
In-Reply-To: <338936.patch.353b8c3ad389@nixpkgs.nixlore.dev>
References: <338936@nixpkgs.nixlore.dev> <338936.patch.353b8c3ad389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338936#discussion_r1740336172
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heliocron/package.nix b/pkgs/by-name/he/heliocron/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "heliocron";
> +  version = "0.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "mfreeborn";
> +    repo = pname;

```suggestion
    repo = "heliocron";
```
