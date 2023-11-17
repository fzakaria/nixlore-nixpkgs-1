From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlfut: init at 1.1.0
Date: Fri, 17 Nov 2023 23:38:33 +0000
Message-ID: <268106.rc1397993806@nixpkgs.nixlore.dev>
In-Reply-To: <268106@nixpkgs.nixlore.dev>
References: <268106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268106#discussion_r1397993806
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/smlfut/default.nix b/pkgs/development/tools/smlfut/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ mlton ];
> +
> +  # Set as an environment variable in all the phase scripts.
> +  MLCOMP = "mlton";
> +
> +  buildFlags = ["all"];

```suggestion
```
