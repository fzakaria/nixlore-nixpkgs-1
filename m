From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: module QtMultimedia is not installed
Date: Fri, 22 Aug 2025 02:11:56 +0000
Message-ID: <390251.c3212794851@nixpkgs.nixlore.dev>
In-Reply-To: <390251@nixpkgs.nixlore.dev>
References: <390251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390251#issuecomment-3212794851
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, normally `environment.systemPackages` is the wrong place to put things, or at best it's a last resort if there's no module option available. In this case unfortunately you do have to put the sddm _theme_ 
packages there (since there's no option for it), while `sddm` itself would definitely not go there.
