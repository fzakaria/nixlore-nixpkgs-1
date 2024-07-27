From: "tko" <tko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Sat, 27 Jul 2024 20:00:25 +0000
Message-ID: <330477.rc1694011034@nixpkgs.nixlore.dev>
In-Reply-To: <330477.patch.61a18c5508bb@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev> <330477.patch.61a18c5508bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#discussion_r1694011034
X-GitHub-Login: tko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volk/package.nix b/pkgs/by-name/vo/volk/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "volk";
> +  version = "3.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "gnuradio";
> +    repo = "volk";
> +    rev = "v${finalAttrs.version}";

Should this be `rev = "v${version}";`

I realize it's probably copypasta from previous where versions were different, but is this normal in other cases?
