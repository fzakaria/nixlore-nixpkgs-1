From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sat, 18 Jan 2025 19:05:08 +0000
Message-ID: <369259.rc1921135007@nixpkgs.nixlore.dev>
In-Reply-To: <369259.rc1919429599@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.rc1919429599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1921135007
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -0,0 +1,15 @@
> +{ buildFHSEnv, umu-launcher-unwrapped }:

I’m pretty new to nixpkgs and all but I’m going to second @LovingMelody on this one, I think adding the options to enable easier overrides would be a good thing, particularly since I suspect that will be something done often as shown with steam there. As mentioned though having it be in a separate PR is fine I think.
