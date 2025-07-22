From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.miraie-ac: init at 1.1.1
Date: Tue, 22 Jul 2025 09:37:48 +0000
Message-ID: <422479.rc2221910342@nixpkgs.nixlore.dev>
In-Reply-To: <422479.patch.8a16a2522b4c@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev> <422479.patch.8a16a2522b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479#discussion_r2221910342
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/miraie/package.nix b/pkgs/servers/home-assistant/custom-components/miraie/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  domain = "miraie";
> +  version = "1.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "rkzofficial";
> +    repo = "ha-miraie-ac";
> +    tag = "v${version}";
> +    hash = lib.fakeHash;

Please use the correct hash.
