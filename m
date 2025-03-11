From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 11 Mar 2025 06:37:49 +0000
Message-ID: <388735.rc1988499873@nixpkgs.nixlore.dev>
In-Reply-To: <388735.patch.a7a65d53a2e2@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.patch.a7a65d53a2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r1988499873
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "2025-02-v2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "unslothai";
> +    repo = "unsloth";
> +    tag = "${version}";
> +    sha256 = "sha256-Z6plMoaay5SU2AlU68T7F7C9i8Zr12C+rNA0BHH1dQ0=";

```suggestion
    hash = "sha256-Z6plMoaay5SU2AlU68T7F7C9i8Zr12C+rNA0BHH1dQ0=";
```
