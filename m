From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-screenshot: Window capture crashes immediatelly
Date: Wed, 21 May 2025 16:10:55 +0000
Message-ID: <409441.c2898513846@nixpkgs.nixlore.dev>
In-Reply-To: <409441@nixpkgs.nixlore.dev>
References: <409441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409441#issuecomment-2898513846
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you using flakes?

Yes, I build my system with `nixos-rebuild switch --flake /etc/nixos`

But I didn't add any flake specific to cosmic, the only input I'm using for the system is `nixpkgs.url = "nixpkgs/nixos-25.05";`
