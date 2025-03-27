From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 02:44:55 +0000
Message-ID: <393448.rc2015430782@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2015136817@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2015136817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2015430782
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "openpubkey";
> +    repo = "opkssh";
> +    rev = version;
> +    hash = "sha256-RtTo/wj4v+jtJ4xZJD0YunKtxT7zZ1esgJOSEtxnLOg=";
> +  };
> +
> +  vendorHash = "sha256-MK7lEBKMVZv4jbYY2Vf0zYjw7YV+13tB0HkO3tCqzEI=";
> +

Okay, addressed all of this in c742edc359b56b61bef057b61e5864ca0ff78ea0. I'm not sure how useful or what exactly the effect of the `passthru.updateScript` changes are (like if any tooling will be able to update the tool to a specific revision of the latest point-in-time tagged release). Can you kindly advise?
