From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation-script: do less when usrbinenv is null
Date: Sun, 05 May 2024 19:50:40 +0000
Message-ID: <309336.c2094927764@nixpkgs.nixlore.dev>
In-Reply-To: <309336@nixpkgs.nixlore.dev>
References: <309336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309336#issuecomment-2094927764
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the actual fix would be modeling this after `environment.etc`.
