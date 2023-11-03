From: "pzant" <pzant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNS3 broken
Date: Fri, 03 Nov 2023 07:41:13 +0000
Message-ID: <265087.c1791994659@nixpkgs.nixlore.dev>
In-Reply-To: <265087@nixpkgs.nixlore.dev>
References: <265087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265087#issuecomment-1791994659
X-GitHub-Login: pzant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Wayland.
I did this temporarily. Maybe it could be written shorter and more correctly?
`(gns3-gui.overrideAttrs (oldAttrs: rec { propagatedBuildInputs =  oldAttrs.propagatedBuildInputs ++ [ qt5.qtwayland ]; }))`
