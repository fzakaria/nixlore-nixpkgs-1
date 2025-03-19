From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Limited number of Nextcloud apps available
Date: Wed, 19 Mar 2025 21:23:42 +0000
Message-ID: <332780.c2738155618@nixpkgs.nixlore.dev>
In-Reply-To: <332780@nixpkgs.nixlore.dev>
References: <332780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332780#issuecomment-2738155618
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had some thoughts about this and I think it should be possible to automate the detection process for Nextcloud apps to use the SPDX identifiers. All official Nextcloud apps are adoption the REUSE specification, so it should be possible to automate checking if an app is compatible with -or-later or only -only.
We could use this to generate the files here, but I think it's better to do this upstream and change the license identifiers, to then build the NixOS tooling to accept the SPDX identifiers from info.xml.
