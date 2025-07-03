From: "joshprk" <joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: add `environmentFile` option
Date: Thu, 03 Jul 2025 05:28:16 +0000
Message-ID: <415394.c3030814057@nixpkgs.nixlore.dev>
In-Reply-To: <415394@nixpkgs.nixlore.dev>
References: <415394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415394#issuecomment-3030814057
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally think it's a good qol feature & it's used in many other similar modules as well. It can be frustrating to have to look through the nixpkgs source code to see what the name of the service is and then trying to logically organize options which are in completely different namespaces.
