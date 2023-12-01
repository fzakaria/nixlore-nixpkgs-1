From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wash-cli: init at 0.24.0
Date: Fri, 01 Dec 2023 04:38:37 +0000
Message-ID: <269385.rc1411595191@nixpkgs.nixlore.dev>
In-Reply-To: <269385.patch.9af32e98fdb8@nixpkgs.nixlore.dev>
References: <269385@nixpkgs.nixlore.dev> <269385.patch.9af32e98fdb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269385#discussion_r1411595191
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wash-cli/package.nix b/pkgs/by-name/wa/wash-cli/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # Tests require the internet and don't work when running in nix
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "wasmCloud Shell (wash) CLI tool";
> +    homepage = "https://wasmcloud.com/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ bloveless ];

`mainProgram = "wash";`
