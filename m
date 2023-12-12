From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS PyQGIS bug/crash regression
Date: Tue, 12 Dec 2023 17:59:36 +0000
Message-ID: <273561.c1852545214@nixpkgs.nixlore.dev>
In-Reply-To: <273561@nixpkgs.nixlore.dev>
References: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561#issuecomment-1852545214
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for debugging @dvdkon . I very much appreciate it and hope it will help us to move forward with this issue.
I immediately expected the problem with sip upgrade, but there is only very small version difference between nixos 23.05 and unstable (6.7.7 -> 6.7.11). 

If this is really silent regression which we didn't notice at all, then we pay a big price for not running unit tests (#267919).
