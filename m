From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.readme-renderer: 45.0 -> 46.0, correct optional-dependencies, fail hard if optional dependencies are missing
Date: Fri, 11 Dec 2026 20:55:57 +0000
Message-ID: <600034.c7634636344@nixpkgs.nixlore.dev>
In-Reply-To: <600034@nixpkgs.nixlore.dev>
References: <600034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600034#issuecomment-7634636344
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `python3Packages.twine` and by extension a bunch of other things.
