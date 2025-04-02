From: "TessyJames28" <TessyJames28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Arandr nondeterministic fix
Date: Wed, 02 Apr 2025 05:38:50 +0000
Message-ID: <395245.rc2024102653@nixpkgs.nixlore.dev>
In-Reply-To: <395245.rc2023534750@nixpkgs.nixlore.dev>
References: <395245@nixpkgs.nixlore.dev> <395245.rc2023534750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395245#discussion_r2024102653
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arandr/package.nix b/pkgs/by-name/ar/arandr/package.nix
> @@ -16,11 +17,22 @@ buildPythonApplication rec {
> [...]
> +  #url = "https://christian.amsuess.com/tools/arandr/files/${pname}-${version}.tar.gz";
> +  #hash = "sha256-5Mu+Npi7gSs5V3CHAXS+AJS7rrOREFqBH5X0LrGCrgI=";
> +  #};
> +
> +  src = fetchFromGitLab {
> +    owner = "arandr";
> +    repo = "arandr";
> +    rev = version;

Done
