From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inhibridge: init at 0.3.0
Date: Thu, 09 May 2024 17:37:31 +0000
Message-ID: <268276.rc1595771762@nixpkgs.nixlore.dev>
In-Reply-To: <268276.patch.0407dd70a52d@nixpkgs.nixlore.dev>
References: <268276@nixpkgs.nixlore.dev> <268276.patch.0407dd70a52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268276#discussion_r1595771762
X-GitHub-Login: Sigmanificient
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

Remove `with ;`
See: https://github.com/NixOS/nixpkgs/issues/208242
