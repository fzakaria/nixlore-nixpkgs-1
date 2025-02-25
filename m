From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/radarr,lidarr,readarr,whisparr,prowlarr: add settings option
Date: Tue, 25 Feb 2025 19:50:09 +0000
Message-ID: <384052.c2683128234@nixpkgs.nixlore.dev>
In-Reply-To: <384052@nixpkgs.nixlore.dev>
References: <384052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384052#issuecomment-2683128234
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Like mentioned, we could set an API key via the new options, and use curl to test the api.
> 
> Good point. There is the prometheus `exportarr-sonarr` test which did that in the Sonarr PR, though I believe it was reverted and not added back.

the test is still present. It used to manually placed the xml file and then test it. https://github.com/NixOS/nixpkgs/blob/f61f6ab16b97a88d82020050655d6d2dd8a20d0d/nixos/tests/prometheus-exporters.nix#L359-L397

I can adjust it.
