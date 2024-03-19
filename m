From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vidmerger: init at 0.3.2
Date: Tue, 19 Mar 2024 23:56:47 +0000
Message-ID: <297266.rc1531287536@nixpkgs.nixlore.dev>
In-Reply-To: <297266.rc1531260990@nixpkgs.nixlore.dev>
References: <297266@nixpkgs.nixlore.dev> <297266.rc1531260990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297266#discussion_r1531287536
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

@eclairevoyant I already changed the `license` to `mit`. I searched where this package is already available on other package managers and registries and I found it's marked as MIT in `crates.io` and in the `aur` it' s also marked as MIT (As shown in the provided in the screenshot bellow).

![image](https://github.com/NixOS/nixpkgs/assets/88513682/2d147ea3-b313-470f-9874-51fa1a2b08df)
