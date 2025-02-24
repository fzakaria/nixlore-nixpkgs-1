From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] Add coq Matrix package 8.18
Date: Mon, 24 Feb 2025 06:12:02 +0000
Message-ID: <373307.rc1967080329@nixpkgs.nixlore.dev>
In-Reply-To: <373307.patch.fd245f3f31a5@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev> <373307.patch.fd245f3f31a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307#discussion_r1967080329
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-matrix/default.nix b/pkgs/development/coq-modules/coq-matrix/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  mkCoqDerivation,
> +  coq,
> +  version ? null,
> +}:
> +mkCoqDerivation {
> +  pname = "matrix";
> +  owner = "zhengpushi";
> +  repo = "CoqMatrix";

```suggestion
  owner = "zhengpushi";
  pname = "CoqMatrix";
```
