From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nginx: location sorts break regex matching
Date: Sun, 27 Apr 2025 11:18:02 +0000
Message-ID: <402211.c2833395758@nixpkgs.nixlore.dev>
In-Reply-To: <402211@nixpkgs.nixlore.dev>
References: <402211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402211#issuecomment-2833395758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required because attrsets are sorted and working with lists here would make overwriting or adding to an entry very hard.
