From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-max-2-fan-control: init at 1.0.0
Date: Wed, 04 Mar 2026 18:23:28 +0000
Message-ID: <366704.rc2885365065@nixpkgs.nixlore.dev>
In-Reply-To: <366704.patch.5f3e996f66d0@nixpkgs.nixlore.dev>
References: <366704@nixpkgs.nixlore.dev> <366704.patch.5f3e996f66d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366704#discussion_r2885365065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/win-max-2-fan-control/default.nix b/pkgs/tools/misc/win-max-2-fan-control/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "win-max-2-fan-control";
> +  version = "0-unstable-2023-02-16";
> +
> +  src = fetchFromGitHub {
> +    hash = "sha256-rU0n+4glTWHWjbvbc7Se0O53g1mVDwBP5SkH4ftwNWk=";
> +    owner = "matega";
> +    repo = "win-max-2-fan-control";
> +    rev = "a9e65011e0b45d0a76fc5307ad2b7b585410dece";

```suggestion
    owner = "matega";
    repo = "win-max-2-fan-control";
    rev = "a9e65011e0b45d0a76fc5307ad2b7b585410dece";
    hash = "sha256-rU0n+4glTWHWjbvbc7Se0O53g1mVDwBP5SkH4ftwNWk=";
```
