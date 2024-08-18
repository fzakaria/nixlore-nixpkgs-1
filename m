From: "AlisterH" <AlisterH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update to freeoffice/softmaker-office 2024
Date: Sun, 18 Aug 2024 17:16:08 +0000
Message-ID: <335639.c2295330731@nixpkgs.nixlore.dev>
In-Reply-To: <335639@nixpkgs.nixlore.dev>
References: <335639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335639#issuecomment-2295330731
X-GitHub-Login: AlisterH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be honest, I'm not sure how to test actually running them, so if someone can tell me it would be much appreciated.

OK, it was as simple as adding this to `environment.systemPackages` in `configuration.nix`: 
`(callPackage /home/alister/devel/nixpkgs/pkgs/applications/office/softmaker/freeoffice.nix {})`
So it all seems to work OK.
