From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: init at 0.2.1
Date: Sun, 06 Apr 2025 19:01:00 +0000
Message-ID: <396518.rc2030232836@nixpkgs.nixlore.dev>
In-Reply-To: <396518.rc2030132905@nixpkgs.nixlore.dev>
References: <396518@nixpkgs.nixlore.dev> <396518.rc2030132905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396518#discussion_r2030232836
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "mslicer";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "connorslade";
> +    repo = pname;

oops! fixed; thanks for catching
