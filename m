From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Sun, 24 Mar 2024 11:54:18 +0000
Message-ID: <296950.rc1536797349@nixpkgs.nixlore.dev>
In-Reply-To: <296950.rc1536413602@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev> <296950.rc1536413602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#discussion_r1536797349
X-GitHub-Login: AndersonTorres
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

This is really unlikely.  In the cases it happens, we prefer to comment with something like:

```nix
# upstream use tags as moving targets
```

To be honest I have seen it only once -  in the `tar.gz` file provided by Xorriso!
