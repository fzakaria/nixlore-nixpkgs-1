From: "YvesStraten" <YvesStraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: init at 8.2-unstable-2024-04-30
Date: Fri, 17 May 2024 06:45:49 +0000
Message-ID: <312338.rc1604426226@nixpkgs.nixlore.dev>
In-Reply-To: <312338.rc1604399968@nixpkgs.nixlore.dev>
References: <312338@nixpkgs.nixlore.dev> <312338.rc1604399968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312338#discussion_r1604426226
X-GitHub-Login: YvesStraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
> @@ -0,0 +1,19 @@
> [...]
> +    sha256 = "1xi7bk8yicdvpn17cjws9q4xff8dcgl664i6pkdyhfwwg3j6j1b1";
> +    fetchSubmodules = true;
> +  };
> +
> +  meta = with lib; {
> +    description = "Pijuliu's picom fork";
> +    homepage = "https://github.com/pijulius/picom";
> +    maintainers = with maintainers; oldAttrs.meta.maintainers ++ [ YvesStraten ];

Sorry, I just did what Picom Jonaburg did as I thought its right, will remove
