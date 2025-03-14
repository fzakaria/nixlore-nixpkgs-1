From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinchflat: init at 2025.3.17, nixos/pinchflat: init
Date: Fri, 14 Mar 2025 22:09:23 +0000
Message-ID: <364135.rc1996349939@nixpkgs.nixlore.dev>
In-Reply-To: <364135.patch.0f505a0c83d2@nixpkgs.nixlore.dev>
References: <364135@nixpkgs.nixlore.dev> <364135.patch.0f505a0c83d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364135#discussion_r1996349939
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

Does upstream only support x86_64?
