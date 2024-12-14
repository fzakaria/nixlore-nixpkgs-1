From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Sat, 14 Dec 2024 19:31:30 +0000
Message-ID: <365218.c2543320928@nixpkgs.nixlore.dev>
In-Reply-To: <365218@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#issuecomment-2543320928
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some improvements can be made, such as avoiding the `with` expressions (https://nix.dev/guides/best-practices#with-scopes), possibly using `recursiveUpdate` (https://nix.dev/guides/best-practices#updating-nested-attribute-sets) and other nitpicks.

I will look into this.
