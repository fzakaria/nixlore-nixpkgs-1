From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inhibridge: init at 0.3.0
Date: Thu, 09 May 2024 19:28:38 +0000
Message-ID: <268276.rc1595883106@nixpkgs.nixlore.dev>
In-Reply-To: <268276.rc1595771762@nixpkgs.nixlore.dev>
References: <268276@nixpkgs.nixlore.dev> <268276.rc1595771762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268276#discussion_r1595883106
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inhibridge/package.nix b/pkgs/by-name/in/inhibridge/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "inhibridge";
> +    rev = version;
> +    hash = "sha256-cKVw3Gd4Ml8BeXjZqTN6ToeRzO9PI+Sn45gpltlRuWM=";
> +  };
> +
> +  cargoHash = "sha256-uKSbxAsGUR2nYfdtiTR/bgPBQunqYLzx3+CmszNilPQ=";
> +
> +  meta = with lib; {

As per Sandro's comment in that issue, with lib in small scopes like meta is fine
