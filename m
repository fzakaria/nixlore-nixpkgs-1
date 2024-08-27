From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volantes-cursors: don't build on aarch64-darwin
Date: Tue, 27 Aug 2024 17:42:17 +0000
Message-ID: <337750.c2313164055@nixpkgs.nixlore.dev>
In-Reply-To: <337750@nixpkgs.nixlore.dev>
References: <337750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337750#issuecomment-2313164055
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it times out on hydra, but does it complete locally?
if yes, then set hydraPlatforms instead.
