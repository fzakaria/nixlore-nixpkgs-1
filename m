From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mullvad-vpn wipes out all network access
Date: Tue, 04 Jun 2024 15:21:48 +0000
Message-ID: <314694.c2147808926@nixpkgs.nixlore.dev>
In-Reply-To: <314694@nixpkgs.nixlore.dev>
References: <314694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314694#issuecomment-2147808926
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy/pasting from a different comment: 
https://github.com/NixOS/nixpkgs/issues/281102#issuecomment-1892733083

In the mullvad gui, under VPN settings, what do you have set for:

    Local Network Sharing
    Lockdown mode

You probably want Local Network Sharing -> Enabled and Lockdown mode -> Disabled.

I suspect mullvad may be changing those settings on update. And it does look like the Mullvad package was updated recently in #312499
