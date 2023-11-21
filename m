From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapzap: init at 4.5.5.2
Date: Tue, 21 Nov 2023 10:02:12 +0000
Message-ID: <268553.rc1400322314@nixpkgs.nixlore.dev>
In-Reply-To: <268553.patch.4ecb17e4cf84@nixpkgs.nixlore.dev>
References: <268553@nixpkgs.nixlore.dev> <268553.patch.4ecb17e4cf84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268553#discussion_r1400322314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "zapzap-linux";
> +    repo = "zapzap";
> +    rev = version;
> +    hash = "sha256-8IeFGTI+5kbeFGqH5DpHCY8pqzGhE48hPCEIKIe7jAM=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    setuptools

setuptools goes to nativeBuildInputs
