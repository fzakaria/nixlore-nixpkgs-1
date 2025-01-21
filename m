From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geteduroam-cli: init at 0.4
Date: Tue, 21 Jan 2025 14:19:45 +0000
Message-ID: <374524.rc1923815274@nixpkgs.nixlore.dev>
In-Reply-To: <374524.rc1923777042@nixpkgs.nixlore.dev>
References: <374524@nixpkgs.nixlore.dev> <374524.rc1923777042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374524#discussion_r1923815274
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geteduroam-cli/package.nix b/pkgs/by-name/ge/geteduroam-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    tag = version;
> +    hash = "sha256-9+IjrHg536/6ulj94CBhYWY0S3aNA7Ne4JQynMmsLxE=";
> +  };
> +
> +  vendorHash = "sha256-9SNjOC59wcEkxJqBXsgYClHKGH7OFWk3t/wMPLANAy0=";
> +
> +  nativeBuildInputs = [
> +    makeWrapper

In fact it's dead code from my tests with the GUI, sorry about that
