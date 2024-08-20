From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to update suwayomi-server by setting package field
Date: Tue, 20 Aug 2024 13:52:30 +0000
Message-ID: <335933.c2298919051@nixpkgs.nixlore.dev>
In-Reply-To: <335933@nixpkgs.nixlore.dev>
References: <335933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335933#issuecomment-2298919051
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked your configuration and everything seemed alright, but I found out that you updated your flakes input before I committed the version 1.1.1 of suwayomi-server into nixpkgs! You can update your inputs with `nix flake update`, or just the unstable input with `nix flake update nixpkgs-unstable`. Hope that will solve it!
