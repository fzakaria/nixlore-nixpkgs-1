From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vidmerger: init at 0.3.2
Date: Tue, 19 Mar 2024 23:42:32 +0000
Message-ID: <297266.rc1531270011@nixpkgs.nixlore.dev>
In-Reply-To: <297266.rc1531260990@nixpkgs.nixlore.dev>
References: <297266@nixpkgs.nixlore.dev> <297266.rc1531260990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297266#discussion_r1531270011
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

@eclairevoyant  yes the licensing as mentioned in the README.md is MIT but with the absence of a LICENSE.md file in the content of the repo I assumed it would be safer to mark it as unfree. I don't know if this case occurred before while packaging other software in nixpkgs. I would change the `meta.license` attribute to `licenses.mit` as your review suggests for now. Thx
