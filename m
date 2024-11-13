From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parsedmarc: correct location of dependency management
Date: Wed, 13 Nov 2024 20:38:05 +0000
Message-ID: <337081.c2474736714@nixpkgs.nixlore.dev>
In-Reply-To: <337081@nixpkgs.nixlore.dev>
References: <337081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337081#issuecomment-2474736714
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you’re asking me—I have no idea; I don’t know what elasticsearch-dsl is or how to identify that its version is broken. I don’t personally use that functionality.

This PR is a proposal that management of `python3Packages.parsedmarc`’s dependencies—whatever that entails—happens in `python3Packages.parsedmarc`, not downstream in `parsedmarc`.
