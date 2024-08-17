From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luminous-ttv: init at 0.5.7
Date: Sat, 17 Aug 2024 23:44:19 +0000
Message-ID: <335481.rc1720853635@nixpkgs.nixlore.dev>
In-Reply-To: <335481.patch.a9fb62f1e3f5@nixpkgs.nixlore.dev>
References: <335481@nixpkgs.nixlore.dev> <335481.patch.a9fb62f1e3f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335481#discussion_r1720853635
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luminous-ttv/package.nix b/pkgs/by-name/lu/luminous-ttv/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "luminous-ttv";
> +  version = "0.5.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "AlyoshaVasilieva";
> +    repo = pname;
> +    rev = "v{version}";

```suggestion
    rev = "v${version}";
```
