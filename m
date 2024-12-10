From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: init at 2412
Date: Tue, 10 Dec 2024 12:57:43 +0000
Message-ID: <352205.rc1878050075@nixpkgs.nixlore.dev>
In-Reply-To: <352205.patch.01d6f87b71bd@nixpkgs.nixlore.dev>
References: <352205@nixpkgs.nixlore.dev> <352205.patch.01d6f87b71bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352205#discussion_r1878050075
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A fast usermode x86 and x86-64 emulator for Arm64 Linux";
> +    homepage = "https://fex-emu.com/";
> +    platforms = [ "aarch64-linux" ];
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ andre4ik3 ];

missing `mainProgram`?
