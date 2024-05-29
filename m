From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: 2.25.0 -> 2.25.1
Date: Wed, 29 May 2024 07:35:42 +0000
Message-ID: <314489.c2136736401@nixpkgs.nixlore.dev>
In-Reply-To: <314489@nixpkgs.nixlore.dev>
References: <314489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314489#issuecomment-2136736401
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @imincik This PR did only update geoserver itself but not the extensions. I don't know how but the bot needs to invoke `geoserver/update.sh`. I have no experience with this. I thought it would be done automatically once [passthru.updateScript](https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript) is defined since this is what the [docs](https://nix-community.github.io/nixpkgs-update/#introduction) say.
> 
> I just tried out the script and it still works fine.

Good point. We forgot the extensions indeed. Please run the update script by hand and submit the PR. Thanks.
