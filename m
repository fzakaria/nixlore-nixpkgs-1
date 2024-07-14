From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscap: init at 1.3.10
Date: Sun, 14 Jul 2024 19:42:49 +0000
Message-ID: <326745.rc1677194194@nixpkgs.nixlore.dev>
In-Reply-To: <326745.patch.d5d24af2e06e@nixpkgs.nixlore.dev>
References: <326745@nixpkgs.nixlore.dev> <326745.patch.d5d24af2e06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326745#discussion_r1677194194
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +  meta = {
> +    description = "NIST Certified SCAP 1.2 toolkit";
> +    homepage = "https://github.com/OpenSCAP/openscap";
> +    changelog = "https://github.com/OpenSCAP/openscap/blob/${src.rev}/NEWS";
> +    license = lib.licenses.lgpl21Only;
> +    maintainers = with lib.maintainers; [ tochiaha ];
> +    mainProgram = "openscap";

I don't have a `openscap` binary in `$out/bin`. What would the main binary be?
