From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] min-ed-launcher: init at 0.11.3
Date: Tue, 15 Apr 2025 19:29:44 +0000
Message-ID: <386645.rc2045316696@nixpkgs.nixlore.dev>
In-Reply-To: <386645.patch.8c09d46a1182@nixpkgs.nixlore.dev>
References: <386645@nixpkgs.nixlore.dev> <386645.patch.8c09d46a1182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386645#discussion_r2045316696
X-GitHub-Login: ToasterUwU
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

This hash needs changing to `sha256-HJIvbuTsCG51PPVieJbXGyAviqgM9/WPz0+0VhIWz9k=`
