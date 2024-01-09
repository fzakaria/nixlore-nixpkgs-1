From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powersploit: init at 3.0.0-unstable-2020-08-22
Date: Tue, 09 Jan 2024 11:42:27 +0000
Message-ID: <279790.rc1445984915@nixpkgs.nixlore.dev>
In-Reply-To: <279790.patch.d37cc3f3e6c9@nixpkgs.nixlore.dev>
References: <279790@nixpkgs.nixlore.dev> <279790.patch.d37cc3f3e6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279790#discussion_r1445984915
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powersploit/package.nix b/pkgs/by-name/po/powersploit/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "PowerSploit";
> +  version = "v3.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "PowerShellMafia";
> +    repo = "PowerSploit";
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-cFj4IwDyiwQDSYLCcloMQ83T8MOtMcKsyMilfrZOyHs=";

It's a SRI hash, thus `hash` is the preference nowadays.

```suggestion
    hash = "sha256-cFj4IwDyiwQDSYLCcloMQ83T8MOtMcKsyMilfrZOyHs=";
```
