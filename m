From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vpn-slice: add iproute2,iptables to propagatedBuildInputs
Date: Tue, 17 Oct 2023 16:42:29 +0000
Message-ID: <261216.c1766793449@nixpkgs.nixlore.dev>
In-Reply-To: <261216@nixpkgs.nixlore.dev>
References: <261216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261216#issuecomment-1766793449
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The important bit in what you quoted is at the beginning:

> dependencies on other Python packages or system libraries

I'm almost certain that in the general case, binaries don't gets put in $PATH by default just because they are in propagatedBuildInputs. It could be that there's some magic that makes things work in this particular case, but it's not obvious to me where that would be.

Do you have a link to the systemd service definition, by any chance? Is it upstream in NixOS or something you've written?
