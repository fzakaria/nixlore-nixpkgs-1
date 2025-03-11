From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 11 Mar 2025 06:35:15 +0000
Message-ID: <388735.rc1988497494@nixpkgs.nixlore.dev>
In-Reply-To: <388735.patch.4dfea7e0c0a4@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.patch.4dfea7e0c0a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r1988497494
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tyro/default.nix b/pkgs/development/python-modules/tyro/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  version = "0.9.16";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "brentyi";
> +    repo = "tyro";
> +    tag = "v${version}";
> +    sha256 = "sha256-dI6U9t4Y5TxhB710uuTmr9IgRLOEvZ9ZEWyHSWmrxag=";

```suggestion
    hash = "sha256-dI6U9t4Y5TxhB710uuTmr9IgRLOEvZ9ZEWyHSWmrxag=";
```
- #325892
