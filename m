From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: init at 1.8.1
Date: Wed, 20 Dec 2023 15:52:26 +0000
Message-ID: <275638.c1864724174@nixpkgs.nixlore.dev>
In-Reply-To: <275638@nixpkgs.nixlore.dev>
References: <275638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275638#issuecomment-1864724174
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should not be copied and pasted; look at the way `super-slicer` is packaged. Additionally, you might want to offer @ovlach position as a maintainer as well, since they have been packaging this for months while awaiting `bambu-studio` to land in nixpkgs.

I just tried do understand what is happening in the `super-slicer` package. Should I be overriding `prusa-slicer` aswell for orca? Not sure my nix skills are up to this PR then, unless anyone can provide further instructions. @ovlach you are of course more than welcome to take the PR over or replace it, just wanted to step in and help getting this into nixpkgs since I'm using it.
