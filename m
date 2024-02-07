From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: 2.4.0 -> 2.4.1
Date: Wed, 07 Feb 2024 23:53:19 +0000
Message-ID: <284591.c1933131666@nixpkgs.nixlore.dev>
In-Reply-To: <284591@nixpkgs.nixlore.dev>
References: <284591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284591#issuecomment-1933131666
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this shouldn't have been allowed by CI after all, but for different reasons! Check out https://github.com/NixOS/nixpkgs/pull/287083 for more details, we have to move `sbcl` out of `pkgs/by-name` after all :sweat_smile:
