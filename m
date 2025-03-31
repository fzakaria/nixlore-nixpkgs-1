From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine: what(): No such node (root.devices) on Switch
Date: Mon, 31 Mar 2025 12:16:37 +0000
Message-ID: <394003.c2766048341@nixpkgs.nixlore.dev>
In-Reply-To: <394003@nixpkgs.nixlore.dev>
References: <394003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394003#issuecomment-2766048341
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a very old 24.11 -- Sunshine in stable is currently `2025.122.141614` (see search.nixos.org for [details](https://search.nixos.org/packages?query=sunshine)).
If you're using flakes try a `nix flake update` and rebuild -- if channels try the guidance [here](https://wiki.nixos.org/wiki/Updating_NixOS).
