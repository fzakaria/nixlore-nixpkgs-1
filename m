From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kuzu, python3Packages.kuzu: init at 0.9.0
Date: Tue, 04 Mar 2025 00:34:17 +0000
Message-ID: <386879.rc1978426573@nixpkgs.nixlore.dev>
In-Reply-To: <386879.patch.431ceb3f8e26@nixpkgs.nixlore.dev>
References: <386879@nixpkgs.nixlore.dev> <386879.patch.431ceb3f8e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386879#discussion_r1978426573
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kuzu/package.nix b/pkgs/by-name/ku/kuzu/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    python3
> +  ];
> +
> +  meta = with lib; {

Right, thanks!
