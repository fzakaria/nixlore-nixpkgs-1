From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiper: init at 0.2.1
Date: Sat, 25 May 2024 18:10:12 +0000
Message-ID: <312615.rc1614794272@nixpkgs.nixlore.dev>
In-Reply-To: <312615.patch.c78228cc020b@nixpkgs.nixlore.dev>
References: <312615@nixpkgs.nixlore.dev> <312615.patch.c78228cc020b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312615#discussion_r1614794272
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wiper/package.nix b/pkgs/by-name/wi/wiper/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "wiper";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "ikebastuz";
> +    repo = "wiper";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
