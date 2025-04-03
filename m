From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Thu, 03 Apr 2025 11:27:58 +0000
Message-ID: <395656.rc2026804025@nixpkgs.nixlore.dev>
In-Reply-To: <395656.patch.5ea028a8f6ac@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev> <395656.patch.5ea028a8f6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#discussion_r2026804025
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  meta = {
> +    description = "System control panel utility";
> +    homepage = "https://github.com/quantumvoid0/better-control";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "better-control";

```suggestion
    mainProgram = "control";
```
It looks like the executable should be installed as `control`.

https://github.com/quantumvoid0/better-control/blob/e5354be3a86c3cd77f2e21af1c95c93145649383/Makefile#L22-L38
