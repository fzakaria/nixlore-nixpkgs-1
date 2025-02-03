From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.akonadi: restore sqlite default
Date: Mon, 03 Feb 2025 19:02:17 +0000
Message-ID: <292495.c2631826670@nixpkgs.nixlore.dev>
In-Reply-To: <292495@nixpkgs.nixlore.dev>
References: <292495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292495#issuecomment-2631826670
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI i am running sqlite backend now since quite a while without issues.

Having applied this patch: 
https://github.com/Shawn8901/nixpkgs/commit/a92d4a61aa42ca63ee1d933120e734c674969169
and have it applied like here:
https://github.com/Shawn8901/nixos-configuration/blob/e394c2ecdc64a3b1aec2b7d4529113b513a5ab34/modules/nixos/private/desktop.nix#L184

Not sure, should i create a PR for that patch?
