From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caper: init at 0.9
Date: Mon, 22 Apr 2024 15:13:50 +0000
Message-ID: <274558.rc1574934437@nixpkgs.nixlore.dev>
In-Reply-To: <274558.patch.640ef7805e2a@nixpkgs.nixlore.dev>
References: <274558@nixpkgs.nixlore.dev> <274558.patch.640ef7805e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274558#discussion_r1574934437
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caper/package.nix b/pkgs/by-name/ca/caper/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +      More info can be found in the Caper paper (https://www.nik.network/caper/pcap_semantics.pdf).
> +    '';
> +    homepage = "https://gitlab.com/niksu/caper";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ willow_ch ];
> +    mainProgram = "caper";
> +  };

`meta` should be at the end
