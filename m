From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-for-go: init at `unstable-2023-09-06`
Date: Tue, 09 Jan 2024 12:49:49 +0000
Message-ID: <279800.rc1446053800@nixpkgs.nixlore.dev>
In-Reply-To: <279800.patch.8f6f6b4eac40@nixpkgs.nixlore.dev>
References: <279800@nixpkgs.nixlore.dev> <279800.patch.8f6f6b4eac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279800#discussion_r1446053800
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-for-go/package.nix b/pkgs/by-name/c-/c-for-go/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +in
> +buildGoModule {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "xlab";
> +    repo = pname;
> +    rev = "a1822f0a09c1c6c89fc12aeb691a27b3221c73f3";

nit: could add a comment that upstream is not doing releases
