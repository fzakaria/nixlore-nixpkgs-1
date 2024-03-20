From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vidmerger: init at 0.3.2
Date: Wed, 20 Mar 2024 00:44:16 +0000
Message-ID: <297266.rc1531361754@nixpkgs.nixlore.dev>
In-Reply-To: <297266.rc1531260990@nixpkgs.nixlore.dev>
References: <297266@nixpkgs.nixlore.dev> <297266.rc1531260990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297266#discussion_r1531361754
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vidmerger/package.nix b/pkgs/by-name/vi/vidmerger/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildInputs = [
> +    ffmpeg
> +  ];
> +
> +  meta = with lib; {
> +    description = "Merge video & audio files via CLI ";
> +    homepage = "https://github.com/TGotwig/vidmerger";
> +    license = licenses.unfree;

Great . thx
