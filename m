From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-interfaces.target
Date: Tue, 05 Dec 2023 01:09:04 +0000
Message-ID: <272169.c1839827450@nixpkgs.nixlore.dev>
In-Reply-To: <272169@nixpkgs.nixlore.dev>
References: <272169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272169#issuecomment-1839827450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then definitely add a release note entry.

I don't think it is as big. Some of the results are stone age old nixpkgs copies.

When we add `-is:fork` then we are already down to just below 200 https://github.com/search?type=code&q=-repo%3Anixos%2Fnixpkgs+lang%3Anix+network-interfaces.target+-is%3Afork

Edit: even with that there seem to be many repos which truly are just old nixpkgs.
