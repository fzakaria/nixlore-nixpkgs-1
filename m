From: "Buer-Nahida" <Buer-Nahida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zashboard: init at 1.62.1
Date: Sun, 09 Feb 2025 15:25:04 +0000
Message-ID: <380654.rc1948132192@nixpkgs.nixlore.dev>
In-Reply-To: <380654.patch.c6ca3ef79187@nixpkgs.nixlore.dev>
References: <380654@nixpkgs.nixlore.dev> <380654.patch.c6ca3ef79187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380654#discussion_r1948132192
X-GitHub-Login: Buer-Nahida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zashboard/package.nix b/pkgs/by-name/za/zashboard/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A Dashboard Using Clash API";

It's repo's description, maybe should keep it?
![image](https://github.com/user-attachments/assets/361dbefe-93c8-4e92-bae3-ad364c503f7b)
