From: "Sail0rd" <Sail0rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt: init at v0.4.2
Date: Tue, 30 Apr 2024 15:34:36 +0000
Message-ID: <308015.rc1585053318@nixpkgs.nixlore.dev>
In-Reply-To: <308015.rc1585032457@nixpkgs.nixlore.dev>
References: <308015@nixpkgs.nixlore.dev> <308015.rc1585032457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308015#discussion_r1585053318
X-GitHub-Login: Sail0rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt/package.nix b/pkgs/by-name/tt/tt/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "tt";
> +  version = "0.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "lemnos";
> +    repo = "tt";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "oe0gegMINVmbw1UPvSy9G67D4amQTumlrgvb8H+Y4IM=";

absolutely not, it just worked so i did that but i'm gonna change that, thanks 👍
