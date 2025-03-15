From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinchflat: init at 2025.3.17, nixos/pinchflat: init
Date: Sat, 15 Mar 2025 16:31:58 +0000
Message-ID: <364135.rc1997045262@nixpkgs.nixlore.dev>
In-Reply-To: <364135.rc1996349939@nixpkgs.nixlore.dev>
References: <364135@nixpkgs.nixlore.dev> <364135.rc1996349939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364135#discussion_r1997045262
X-GitHub-Login: FliegendeWurst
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

I would specify `platforms.unix`. ofborg will build for x64/ARM Linux/Darwin, and I can test for both Linux architectures. And some basic tests on Darwin.
