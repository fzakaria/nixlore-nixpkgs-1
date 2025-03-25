From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 25 Mar 2025 12:53:25 +0000
Message-ID: <388735.rc2012028580@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2006205219@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2006205219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2012028580
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  pythonImportsCheck = [
> +    "cut_cross_entropy"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Memory-efficient cross-entropy loss implementation using Cut Cross-Entropy (CCE)";
> +    homepage = "https://github.com/apple/ml-cross-entropy";
> +    license = lib.licenses.asl20;

It's [Apple MIT License](https://spdx.org/licenses/AML.html). It's not approved by FSF nor OSI but [Fedora thought "It is free and GPL compatible. "](https://fedoraproject.org/wiki/Licensing/Apple_MIT_License).
