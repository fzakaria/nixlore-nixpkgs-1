From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq: init at 9.0+rc1
Date: Wed, 29 Jan 2025 17:54:56 +0000
Message-ID: <377439.rc1934342709@nixpkgs.nixlore.dev>
In-Reply-To: <377439.rc1934042269@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev> <377439.rc1934042269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439#discussion_r1934342709
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/rocq/default.nix b/pkgs/applications/science/logic/rocq/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +      a formal language to write mathematical definitions, executable
> +      algorithms and theorems together with an environment for
> +      semi-interactive development of machine-checked proofs.
> +    '';
> +    homepage = "https://coq.inria.fr";
> +    license = licenses.lgpl21;
> +    branch = rocq-version;
> +    maintainers = with maintainers; [ roconnor thoughtpolice vbgl Zimmi48 ];

@roconnor @thoughtpolice @Zimmi48 is it fine to keep you here? (maintainers list of rocq-core package (renaming of Coq))
