From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cddlparser: init at 0.5.0
Date: Sun, 08 Jun 2025 03:07:18 +0000
Message-ID: <414527.rc2134363370@nixpkgs.nixlore.dev>
In-Reply-To: <414527.patch.d5c08a2e53ff@nixpkgs.nixlore.dev>
References: <414527@nixpkgs.nixlore.dev> <414527.patch.d5c08a2e53ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414527#discussion_r2134363370
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cddlparser/default.nix b/pkgs/development/python-modules/cddlparser/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  propagatedBuildInputs = [
> +    setuptools
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/tidoust/cddlparser";
> +    downloadPage = "https://github.com/tidoust/cddlparser/releases";
> +    description = "Concise data definition language (RFC 8610) parser implementation in Python.";

```suggestion
    description = "Concise data definition language (RFC 8610) parser implementation in Python";
```
