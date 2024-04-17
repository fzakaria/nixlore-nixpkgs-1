From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: improve usage of `lib.optional` and `lib.optionals`
Date: Wed, 17 Apr 2024 07:09:12 +0000
Message-ID: <304726.c2060534335@nixpkgs.nixlore.dev>
In-Reply-To: <304726@nixpkgs.nixlore.dev>
References: <304726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304726#issuecomment-2060534335
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably merits some discussion; I'm not sure it's intuitive that `lib.lists.optionals` can take any type for the second arg and returns if the first arg is true, but returns an empty list if the first arg is false. Presumably we should have some type checking on the second arg if we're to use it universally.
