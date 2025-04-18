From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: 5.10.4 -> 5.11
Date: Fri, 18 Apr 2025 13:56:20 +0000
Message-ID: <398994.rc2050662921@nixpkgs.nixlore.dev>
In-Reply-To: <398994.patch.30e34896e2ca@nixpkgs.nixlore.dev>
References: <398994@nixpkgs.nixlore.dev> <398994.patch.30e34896e2ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398994#discussion_r2050662921
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/disposable-email-domains/default.nix b/pkgs/development/python-modules/disposable-email-domains/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "Set of disposable email domains";
> +    homepage = "https://github.com/disposable-email-domains/disposable-email-domains";
> +    # The GitHub mentions CC-0 (https://github.com/disposable-email-domains/disposable-email-domains/blob/main/LICENSE.txt),
> +    # but Pypi advertises MIT.
> +    license = lib.licenses.mit;

I think we should go with the license that is next to the source code. The section in the readme suggests CC-0 wasn't an oversight either.
