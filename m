From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arti: 1.1.10 -> 1.1.11
Date: Sun, 10 Dec 2023 01:51:52 +0000
Message-ID: <272275.rc1421670217@nixpkgs.nixlore.dev>
In-Reply-To: <272275.patch.d52e7fea8749@nixpkgs.nixlore.dev>
References: <272275@nixpkgs.nixlore.dev> <272275.patch.d52e7fea8749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272275#discussion_r1421670217
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/arti/default.nix b/pkgs/tools/security/arti/default.nix
> @@ -10,18 +10,18 @@
> [...]
>    src = fetchFromGitLab {
>      domain = "gitlab.torproject.org";
>      group = "tpo";
>      owner = "core";
>      repo = "arti";
>      rev = "arti-v${version}";
> -    sha256 = "sha256-/O13n9YPY0RhSnSM9vJzLTXNuXT6iWrPo7S8EnnKIkw=";
> +    sha256 = "sha256-4/qlO+/GY5/U+jEMCuinqAZPyqtBiyaJ4TGkz8JV5AI=";

```suggestion
    hash = "sha256-4/qlO+/GY5/U+jEMCuinqAZPyqtBiyaJ4TGkz8JV5AI=";
```
