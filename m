From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Sun, 30 Mar 2025 16:57:46 +0000
Message-ID: <394610.c2764646936@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#issuecomment-2764646936
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really really sorry if I'm coming on too strong here, but I also really, _really_ don't want to see more C string manipulation code in nixpkgs, or anywhere for that matter. Skipping this for a few bootstrap packages is absolutely worth the maintenance cost savings of not doing it in C.
