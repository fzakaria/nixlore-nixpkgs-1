From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinchflat: init at 2025.3.17, nixos/pinchflat: init
Date: Sat, 15 Mar 2025 14:38:56 +0000
Message-ID: <364135.rc1996905757@nixpkgs.nixlore.dev>
In-Reply-To: <364135.rc1996349939@nixpkgs.nixlore.dev>
References: <364135@nixpkgs.nixlore.dev> <364135.rc1996349939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364135#discussion_r1996905757
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinchflat/package.nix b/pkgs/by-name/pi/pinchflat/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Your next YouTube media manager";
> +    homepage = "https://github.com/kieraneglin/pinchflat";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ charludo ];
> +    platforms = [ "x86_64-linux" ];

Not sure. I added only `x86_64-linux` since that's the only platform I am actually able to test on. Do you want me to add arm/mac targets regardless?
