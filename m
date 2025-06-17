From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] linphone: 5.1.2 -> 5.2.6
Date: Tue, 17 Jun 2025 07:29:53 +0000
Message-ID: <414360.rc2151533626@nixpkgs.nixlore.dev>
In-Reply-To: <414360.patch.eedb734bb594@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev> <414360.patch.eedb734bb594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360#discussion_r2151533626
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bc-decaf/package.nix b/pkgs/by-name/bc/bc-decaf/package.nix
> @@ -8,7 +8,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "bc-decaf";
> -  version = "unstable-2022-07-20";
> +  version = "linphone-5.2.6";

Uhm so, that change was really familiar and kept nagging at me until I remembered [this comment](https://github.com/NixOS/nixpkgs/pull/220420#issuecomment-1463752372)

So.. hello again @felixsinger it seems we've had this conversation before, sorry I didn't remember sooner :sweat_smile: I would've realized you knew about the update procedure!

Anyway, back to that change, don't you want to use `unstable` naming instead?
