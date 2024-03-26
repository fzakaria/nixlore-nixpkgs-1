From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xTB ecosystem: build with meson, fix (cross) compilation
Date: Tue, 26 Mar 2024 19:46:31 +0000
Message-ID: <299273.r1961559851@nixpkgs.nixlore.dev>
In-Reply-To: <299273@nixpkgs.nixlore.dev>
References: <299273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299273#pullrequestreview-1961559851
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much, I've also already thought myself about switching everything over to meson, as the cmake builds cause a lot of problems in other packages, e.g. 

  * https://github.com/grimme-lab/xtb/issues/981
  * https://github.com/pprcht/gfnff/issues/1
  * https://github.com/pprcht/gfn0/issues/1
  * https://github.com/grimme-lab/CPCM-X/issues/31
  * https://github.com/grimme-lab/numsa/issues/11

So all the stuff in the xTB ecosystem, the main reason why I've added these packages.  If we switch over to Meson we should probably have all packages migrated at once. Thus, in this ecosystem, the remaining packages would be

  * mctc-lib
  * multicharge
  * mstore

(and some more, that haven't yet made it to nixpkgs but only to NixOS-QChem). Could you change those remaining three over to meson+ninja, too? :innocent:
