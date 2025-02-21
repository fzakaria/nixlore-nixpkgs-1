From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdsf: init at 0.5.1
Date: Fri, 21 Feb 2025 14:52:05 +0000
Message-ID: <383954.rc1965612518@nixpkgs.nixlore.dev>
In-Reply-To: <383954.patch.7664ad131279@nixpkgs.nixlore.dev>
References: <383954@nixpkgs.nixlore.dev> <383954.patch.7664ad131279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383954#discussion_r1965612518
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdsf/package.nix b/pkgs/by-name/md/mdsf/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "hougesen";
> +    repo = "mdsf";
> +    rev = "v${version}";

Done!
