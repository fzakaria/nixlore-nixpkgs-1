From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: SearchEngines policies not applying
Date: Tue, 15 Apr 2025 08:51:05 +0000
Message-ID: <389026.c2804315529@nixpkgs.nixlore.dev>
In-Reply-To: <389026@nixpkgs.nixlore.dev>
References: <389026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389026#issuecomment-2804315529
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Librewolf already provides a proper wrapper with its own policies, use that instead: https://github.com/NixOS/nixpkgs/blob/a5748d3adbd72cd2cf73629be6187afdd2293887/pkgs/applications/networking/browsers/librewolf/librewolf.nix#L47
