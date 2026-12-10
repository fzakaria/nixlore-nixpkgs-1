From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Thu, 10 Dec 2026 18:14:09 +0000
Message-ID: <596440.rc4876990496@nixpkgs.nixlore.dev>
In-Reply-To: <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev> <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#discussion_r4876990496
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210181409.zLR1Z9IM21xI4wKHm9P6vDWr_RT-DXT6VmjxNr_2HX4@z>

> diff --git a/pkgs/by-name/li/lichii/package.nix b/pkgs/by-name/li/lichii/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "VERY experimental Nintendo Switch 2 emulator";
> +    homepage = "https://github.com/zortos293/lichii";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ amdlift ];
> +    platforms = lib.platforms.linux;

As is, the derivation doesn't build on aarch64-linux, you can either try fixing that or restrict the `platforms`
