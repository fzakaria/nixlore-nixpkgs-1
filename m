From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Mon, 18 Nov 2024 17:29:07 +0000
Message-ID: <355785.rc1846989905@nixpkgs.nixlore.dev>
In-Reply-To: <355785.patch.cc671e2b6baa@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.patch.cc671e2b6baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1846989905
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault/default-config.nix b/nixos/modules/services/web-apps/porn-vault/default-config.nix
> @@ -0,0 +1,158 @@
> +# See https://gitlab.com/porn-vault/porn-vault/-/blob/dev/config.example.json

Any reason to not just use the JSON file itself and do a `lib.fromJSON` instead?
