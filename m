From: "Herschenglime" <Herschenglime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quartus-prime-lite: Unable to load Tk library
Date: Fri, 24 Jan 2025 05:02:51 +0000
Message-ID: <375852.c2611605454@nixpkgs.nixlore.dev>
In-Reply-To: <375852@nixpkgs.nixlore.dev>
References: <375852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375852#issuecomment-2611605454
X-GitHub-Login: Herschenglime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I ran into this same issue today.

To debug, I installed quartus in a distrobox ubuntu container instead, and it had the same issue, but after installing tk and tcl in the container, questa was able to successfully launch (although I was having licensing issues). 

Perhaps including tk and tcl as buildInputs in the nix definiton could help?

@haskelious @bjornfor I see that you two last bumped the version of quartus available in the repo. Do you have any ideas as to how this could be addressed?
