From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] min-ed-launcher: init at 0.11.3
Date: Tue, 15 Apr 2025 19:50:27 +0000
Message-ID: <386645.rc2045357183@nixpkgs.nixlore.dev>
In-Reply-To: <386645.rc2045316696@nixpkgs.nixlore.dev>
References: <386645@nixpkgs.nixlore.dev> <386645.rc2045316696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386645#discussion_r2045357183
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/min-ed-launcher/package.nix b/pkgs/by-name/mi/min-ed-launcher/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "min-ed-launcher";
> +  version = "0.11.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "rfvgyhn";
> +    repo = "min-ed-launcher";
> +    tag = "v${version}";
> +    hash = "sha256-s+E7DvM2XpfCz6oIeI/Na5NSxN8gHnzWzABXOrPlwLk=";

I updated it but I see that it was the same one (I did an empty one so nix would generate it for me).

I was finally able to reproduce the new has by rebasing on master (should've thought of this sooner).
