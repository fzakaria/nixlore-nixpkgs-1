From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seclists: init at 2023.3
Date: Mon, 16 Oct 2023 06:37:27 +0000
Message-ID: <261322.rc1360178787@nixpkgs.nixlore.dev>
In-Reply-To: <261322.patch.c17509a14238@nixpkgs.nixlore.dev>
References: <261322@nixpkgs.nixlore.dev> <261322.patch.c17509a14238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261322#discussion_r1360178787
X-GitHub-Login: fabaff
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

We should get the source for the upstream location https://github.com/danielmiessler/SecLists. The repo in the Kali GitLab org seems to be a simple clone.
