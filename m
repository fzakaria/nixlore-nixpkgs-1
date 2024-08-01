From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add nginx.virtualHost option
Date: Thu, 01 Aug 2024 23:03:57 +0000
Message-ID: <331618.c2264166766@nixpkgs.nixlore.dev>
In-Reply-To: <331618@nixpkgs.nixlore.dev>
References: <331618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331618#issuecomment-2264166766
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed with Ma27. I understand it was meant to be a simple PR, but I'm coming at it from the point of, I don't think most modules should really be touching nginx config, introducing both unnecessary coupling to nginx and duplication of code for every module that needs to reimplement the same options for parity.
