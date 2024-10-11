From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limo: init at 1.0.8.2; libloot: init at 0.24.1
Date: Fri, 11 Oct 2024 10:17:16 +0000
Message-ID: <342877.rc1796748556@nixpkgs.nixlore.dev>
In-Reply-To: <342877.rc1796287437@nixpkgs.nixlore.dev>
References: <342877@nixpkgs.nixlore.dev> <342877.rc1796287437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342877#discussion_r1796748556
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "General purpose mod manager with support for the NexusMods API and LOOT";
> +    homepage = "https://github.com/limo-app/limo";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "Limo";
> +    maintainers = with lib.maintainers; [ tomasajt ];

I'll add you, since I don't have much experience using this program.
