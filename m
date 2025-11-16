From: "remi-dupre" <remi-dupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dstask: 0.26 -> 0.27 & shell completion
Date: Sun, 16 Nov 2025 07:32:45 +0000
Message-ID: <388299.rc2531601885@nixpkgs.nixlore.dev>
In-Reply-To: <388299.rc2531129859@nixpkgs.nixlore.dev>
References: <388299@nixpkgs.nixlore.dev> <388299.rc2531129859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388299#discussion_r2531601885
X-GitHub-Login: remi-dupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dstask/package.nix b/pkgs/by-name/ds/dstask/package.nix
> @@ -1,29 +1,53 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "naggie";
> -    repo = "dstask";
> -    rev = "v${version}";
> -    sha256 = "sha256-xZFQQDK+yGAv4IbuNe2dvNa3GDASeJY2mOYw94goAIM=";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-bepG8QuOJnV2j1AWNSmfExx+Kpg0TIIhhuS54kftbQc=";

Oh thanks so much, I'm having a hard time using the review script. Did you manage to build & test the binary on your end?
