From: "sim6" <sim6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/geoclue2: not working because Mozilla Location Service is retiring
Date: Tue, 03 Dec 2024 09:31:34 +0000
Message-ID: <321121.c2513991370@nixpkgs.nixlore.dev>
In-Reply-To: <321121@nixpkgs.nixlore.dev>
References: <321121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321121#issuecomment-2513991370
X-GitHub-Login: sim6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yajo `services.geoclue2.geoProviderUrl` is the url to the wifi based geolocation service like https://beacondb.net (https://github.com/NixOS/nixpkgs/blob/732ec1a9eaae7759f086bd6d796877854842da1f/nixos/modules/services/desktops/geoclue2.nix#L128C11-L128C51). It is not for a IP based geolocation service like https://reallyfreefeoip.org.
