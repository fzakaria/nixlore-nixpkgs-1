From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vidmerger: init at 0.3.2
Date: Tue, 19 Mar 2024 23:51:31 +0000
Message-ID: <297266.rc1531280953@nixpkgs.nixlore.dev>
In-Reply-To: <297266.rc1531260990@nixpkgs.nixlore.dev>
References: <297266@nixpkgs.nixlore.dev> <297266.rc1531260990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297266#discussion_r1531280953
X-GitHub-Login: eclairevoyant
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

Marking it unfree is fine if that's really what it's changed to, I'd just rather hear a confirmation from upstream directly, if possible
