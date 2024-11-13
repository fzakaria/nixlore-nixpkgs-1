From: "westrangeloops" <westrangeloops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tide configure not present in $PATH
Date: Wed, 13 Nov 2024 05:17:39 +0000
Message-ID: <284624.c2472414537@nixpkgs.nixlore.dev>
In-Reply-To: <284624@nixpkgs.nixlore.dev>
References: <284624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284624#issuecomment-2472414537
X-GitHub-Login: westrangeloops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I don't fully understand what I do to make it work, but I was thinking that the functions of tide are .fish, so they need to be available for fish so I just copy all the functions from nix/store/...-fishplugin-tide-6.1.1/share/fish/vendor_functions.d/ to .config/fish/functions, for what I see in the plugin there are copied to tide store not fish, maybe I'm just talking no sense but somehow it works.
