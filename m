From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-validate: init at v0.0.1
Date: Tue, 27 Feb 2024 11:13:00 +0000
Message-ID: <291373.rc1504059548@nixpkgs.nixlore.dev>
In-Reply-To: <291373.patch.1e8296440451@nixpkgs.nixlore.dev>
References: <291373@nixpkgs.nixlore.dev> <291373.patch.1e8296440451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291373#discussion_r1504059548
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-validate/package.nix b/pkgs/by-name/ku/kubectl-validate/package.nix
> @@ -0,0 +1,33 @@
> +{ lib, buildGoModule, fetchFromGitHub, nix-update-script }:

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
, nix-update-script
}:
```
