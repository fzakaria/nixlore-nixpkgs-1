From: "JeffDess" <JeffDess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: anyconnect
Date: Sat, 01 Feb 2025 23:20:42 +0000
Message-ID: <306647.c2629157234@nixpkgs.nixlore.dev>
In-Reply-To: <306647@nixpkgs.nixlore.dev>
References: <306647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306647#issuecomment-2629157234
X-GitHub-Login: JeffDess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also like that package. Company's VPN is Meraki AnyConnect with SAML, this is the only app on Linux I've managed to connect with (auth app must use a webview). I've spent some time trying to package it myself, but also hit signature errors similar to @TheToto on the systemd service (vpnd). I managed to build the client (vpnui), but it is crashing at launch if vpnd is not running. 

If this might help, there was also prior work made on the [Arch packager](https://github.com/ariel-miculas/cisco-secureclient). Not Nix related, but it helped me outline the install steps I had to follow to write the derivation.
