From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Rainbowcrack: init at 1.8
Date: Wed, 18 Oct 2023 09:33:10 +0000
Message-ID: <261760.rc1363562556@nixpkgs.nixlore.dev>
In-Reply-To: <261760.r1684578183@nixpkgs.nixlore.dev>
References: <261760@nixpkgs.nixlore.dev> <261760.r1684578183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261760#discussion_r1363562556
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rainbowcrack/default.nix b/pkgs/tools/security/rainbowcrack/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mkdir -p $out/bin
> +    cp -r * $out/bin
> +  '';
> +
> +  meta = with pkgs.lib; {
> +    description = "Rainbowcrack packaging for Kali Linux";
> +    homepage = "https://gitlab.com/kalilinux/packages/rainbowcrack";
> +    maintainers = with maintainers; [ ];

Same here
