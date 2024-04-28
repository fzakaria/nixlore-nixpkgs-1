From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamtransfer: init at unstable-2024-04-05
Date: Sun, 28 Apr 2024 19:47:40 +0000
Message-ID: <307521.rc1582356181@nixpkgs.nixlore.dev>
In-Reply-To: <307521.patch.d03ed87bd1ea@nixpkgs.nixlore.dev>
References: <307521@nixpkgs.nixlore.dev> <307521.patch.d03ed87bd1ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307521#discussion_r1582356181
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamtransfer/package.nix b/pkgs/by-name/ha/hamtransfer/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tool for transferring files over amateur radio using modern techniques";
> +    homepage = "https://github.com/ThomasHabets/hamtransfer";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ matthewcroughan sarcasticadmin pkharvey ];
> +    mainProgram = "hamtransfer";

`hamtransfer` isnt one of the binaries.

Regardless, I dont think theres a main binary here. Should this be omitted?
