From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.listparser: init at 0.20
Date: Tue, 25 Jun 2024 12:34:47 +0000
Message-ID: <322192.c2188817069@nixpkgs.nixlore.dev>
In-Reply-To: <322192@nixpkgs.nixlore.dev>
References: <322192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322192#issuecomment-2188817069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 You might want to read earlier comment threads here for context

After finding the resolved review thread and thinking a bit about it, I could finally understand why the change was done. The justification for it is not sufficient and just hacks around our future plans, making things more complicated than they need to be. The package here should and must use buildPythonPackage and I personally do not have a preference if the new or old names are used but it is probably better to use the newer ones.

That there is a personal disliking for the naming doesn't allow that we make a special exception for a package where there is no reason to do so. I also had other naming suggestions in the PR where it was done but matching upstreams python code is a good justification.
