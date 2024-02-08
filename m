From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shufflecake: init at 0.4.4
Date: Thu, 08 Feb 2024 13:38:37 +0000
Message-ID: <275805.rc1482991088@nixpkgs.nixlore.dev>
In-Reply-To: <275805.patch.2ced6caf069f@nixpkgs.nixlore.dev>
References: <275805@nixpkgs.nixlore.dev> <275805.patch.2ced6caf069f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275805#discussion_r1482991088
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/shufflecake/default.nix b/pkgs/os-specific/linux/shufflecake/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A plausible deniability (hidden storage) layer for Linux";
> +    homepage = "https://shufflecake.net";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ oluceps ];
> +    platforms = platforms.linux;

set `mainProgram`
