From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.world-bank-data: init at 0.1.4
Date: Sun, 20 Oct 2024 22:45:59 +0000
Message-ID: <347774.rc1807960225@nixpkgs.nixlore.dev>
In-Reply-To: <347774.rc1798969375@nixpkgs.nixlore.dev>
References: <347774@nixpkgs.nixlore.dev> <347774.rc1798969375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347774#discussion_r1807960225
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/world-bank-data/default.nix b/pkgs/development/python-modules/world-bank-data/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "world_bank_data"
> +  ];
> +
> +  meta = {
> +    description = "World Bank Data API in Python";
> +    homepage = "https://pypi.org/project/world-bank-data";

This got marked resolved but the derivation didn't get updated.
