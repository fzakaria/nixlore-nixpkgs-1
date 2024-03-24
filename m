From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Sun, 24 Mar 2024 11:56:57 +0000
Message-ID: <296950.rc1536797756@nixpkgs.nixlore.dev>
In-Reply-To: <296950.rc1536413602@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev> <296950.rc1536413602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#discussion_r1536797756
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bittorrent/package.nix b/pkgs/by-name/vl/vlc-bittorrent/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "vlc-bittorrent";
> +  version = "2.15.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "johang";
> +    repo = pname;
> +    rev = "6810d479e6c1f64046d3b30efe78774b49d1c95b";

Yeah, after thinking about it for a couple minutes I realized how unlikely it is. Made the change.
