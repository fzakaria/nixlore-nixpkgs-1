From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubefetch: init at 0.7.2
Date: Sun, 09 Jun 2024 19:58:06 +0000
Message-ID: <312735.rc1632381125@nixpkgs.nixlore.dev>
In-Reply-To: <312735.rc1632070265@nixpkgs.nixlore.dev>
References: <312735@nixpkgs.nixlore.dev> <312735.rc1632070265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312735#discussion_r1632381125
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubefetch/package.nix b/pkgs/by-name/ku/kubefetch/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "kubefetch";
> +    rev = "${version}";
> +    hash = "sha256-ksnqlfm++Np5I7ZUXvVPgm3T2hHM6x9sAWdmK0Whn5k=";
> +  };
> +
> +  vendorHash = "sha256-qsncOsCxepySJI+rJnzbIGxSWlxMzqShtzcEoJD2UPw=";
> +
> +  meta = {

`meta.mainProgram` is already defined on line 24.
