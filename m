From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windmill: 1.333.2 -> 1.410.3
Date: Sun, 02 Feb 2025 21:55:37 +0000
Message-ID: <350049.c2629573780@nixpkgs.nixlore.dev>
In-Reply-To: <350049@nixpkgs.nixlore.dev>
References: <350049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350049#issuecomment-2629573780
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A manual update on nixpkgs would be the easy start. You have to update the version in the derivation then fix the hashes from the error message.
An update script uses bash or python and is a bit more involved, although there are tons of examples in nixpkgs.
Dont hesitate to reach out if anything !
