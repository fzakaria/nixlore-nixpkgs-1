From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.emacs-conflict: init at 0-unstable-2022-11-21
Date: Tue, 21 May 2024 12:00:00 +0000
Message-ID: <313309.rc1608198409@nixpkgs.nixlore.dev>
In-Reply-To: <313309.patch.09aad836d860@nixpkgs.nixlore.dev>
References: <313309@nixpkgs.nixlore.dev> <313309.patch.09aad836d860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313309#discussion_r1608198409
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-conflict/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-conflict/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ibizaman";
> +    repo = "emacs-conflict";
> +    rev = "9f236b93930f3ceb4cb0258cf935c99599191de3";
> +    sha256 = "sha256-DIGvnotSQYIgHxGxtyCALHd8ZbrfkmdvjLXlkcqQ6v4=";
> +  };
> +
> +  buildInputs = [ emacs ];

Not needed.

```suggestion
```
