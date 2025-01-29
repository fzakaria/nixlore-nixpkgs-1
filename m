From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq: init at 9.0+rc1
Date: Wed, 29 Jan 2025 14:54:53 +0000
Message-ID: <377439.rc1934042269@nixpkgs.nixlore.dev>
In-Reply-To: <377439.r2577854120@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev> <377439.r2577854120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439#discussion_r1934042269
X-GitHub-Login: vbgl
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

Please let these people know. I agree to be listed there. You (Pierre) may want to add yourself to the list.
