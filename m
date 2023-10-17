From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seclists: init at 2023.3
Date: Tue, 17 Oct 2023 04:07:00 +0000
Message-ID: <261322.rc1361484508@nixpkgs.nixlore.dev>
In-Reply-To: <261322.rc1360178787@nixpkgs.nixlore.dev>
References: <261322@nixpkgs.nixlore.dev> <261322.rc1360178787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261322#discussion_r1361484508
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/seclists/default.nix b/pkgs/tools/security/seclists/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitLab {
> +    group = "kalilinux";
> +    owner = "packages";
> +    repo = "seclists";
> +    rev = "upstream/${version}";
> +    hash = "sha256-mJgCzp8iKzSWf4Tud5xDpnuY4aNJmnEo/hTcuGTaOWM=";
> +  };

Changes made!
