From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bemoji: init at 0.3.0
Date: Wed, 18 Oct 2023 17:01:11 +0000
Message-ID: <261852.rc1364234527@nixpkgs.nixlore.dev>
In-Reply-To: <261852.r1685656506@nixpkgs.nixlore.dev>
References: <261852@nixpkgs.nixlore.dev> <261852.r1685656506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261852#discussion_r1364234527
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bemoji/default.nix b/pkgs/applications/misc/bemoji/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "bemoji";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "marty-oehme";
> +    repo = pname;

```suggestion
    repo = "bemoji";
```

pname and repo are semantically different
