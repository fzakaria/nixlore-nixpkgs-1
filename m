From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Mon, 04 Mar 2024 21:25:01 +0000
Message-ID: <290662.c1977484546@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1977484546
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be this one, right?

`Mar 04 22:13:06 ulysses-desktop pcscd[5658]: 00008314 dyn_unix.c:105:DYN_GetAddress() IFDHCreateChannelByName: /nix/store/149bn9r4wdj26gnzrb3rgasrdiks87kv-pcscd-plugins/ACR38UDriver.bundle/Contents/Linux/ACR38UDriver: undefined symbol: IFDHCreateChannelByName`
