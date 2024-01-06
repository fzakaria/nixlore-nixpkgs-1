From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmd-wrapped: init at 0.1.1
Date: Sat, 06 Jan 2024 03:08:44 +0000
Message-ID: <278998.rc1443593135@nixpkgs.nixlore.dev>
In-Reply-To: <278998.rc1443496716@nixpkgs.nixlore.dev>
References: <278998@nixpkgs.nixlore.dev> <278998.rc1443496716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278998#discussion_r1443593135
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmd-unwrapped/package.nix b/pkgs/by-name/cm/cmd-unwrapped/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  cargoSha256 = "sha256-i6LgLvLMDF696Tpn4yVA1XNuaTrABLVg3SgclHBq6Go=";
> +
> +  meta = with lib; {
> +    description = "Find out what the past year looks like in commandline";
> +    homepage = "https://github.com/YiNNx/cmd-wrapped";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

Just a newbie’s doubt, when should I use unix?
