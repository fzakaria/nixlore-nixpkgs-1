From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.omemo: init at 1.2.0, python3Packages.twomemo: init at 1.1.0, python3Packages.oldmemo: init at 1.1.0
Date: Thu, 15 May 2025 19:50:39 +0000
Message-ID: <407423.rc2091864039@nixpkgs.nixlore.dev>
In-Reply-To: <407423.patch.5ad9000aba60@nixpkgs.nixlore.dev>
References: <407423@nixpkgs.nixlore.dev> <407423.patch.5ad9000aba60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407423#discussion_r2091864039
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omemo/default.nix b/pkgs/development/python-modules/omemo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      A backend for OMEMO in the urn:xmpp:omemo:2 namespace (the most recent version of the specification) is available
> +      in the python-twomemo Python package.
> +      A backend for (legacy) OMEMO in the eu.siacs.conversations.axolotl namespace is available in the python-oldmemo
> +      package.
> +      Multiple backends can be loaded and used at the same time, the library manages their coexistence transparently.
> +    '';
> +    homepage = "https://github.com/Syndace/python-omemo";
> +    changelog = "https://github.com/Syndace/python-omemo/blob/v${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/Syndace/python-omemo/blob/${src.tag}/CHANGELOG.md";
```
