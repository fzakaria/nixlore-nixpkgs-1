From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Install git if flake support is enabled
Date: Thu, 11 Jul 2024 07:48:14 +0000
Message-ID: <326020.c2222263476@nixpkgs.nixlore.dev>
In-Reply-To: <326020@nixpkgs.nixlore.dev>
References: <326020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326020#issuecomment-2222263476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don't think we can change porgrams.git.package because most people will rely on the default and we will probably switch the package for many people by accident.
