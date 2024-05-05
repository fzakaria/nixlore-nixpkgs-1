From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation-script: do less when usrbinenv is null
Date: Sun, 05 May 2024 18:41:51 +0000
Message-ID: <309336.c2094908324@nixpkgs.nixlore.dev>
In-Reply-To: <309336@nixpkgs.nixlore.dev>
References: <309336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309336#issuecomment-2094908324
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue then becomes that when switching from not-null to null, you get a dangling symlink. I'm against this approach.
