From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamtransfer: init at unstable-2024-04-05
Date: Sun, 28 Apr 2024 23:18:10 +0000
Message-ID: <307521.rc1582434470@nixpkgs.nixlore.dev>
In-Reply-To: <307521.rc1582356181@nixpkgs.nixlore.dev>
References: <307521@nixpkgs.nixlore.dev> <307521.rc1582356181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307521#discussion_r1582434470
X-GitHub-Login: MatthewCroughan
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

Good catch!
