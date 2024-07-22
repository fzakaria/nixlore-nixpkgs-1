From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.extruct: 0.16.0 -> 0.17.0
Date: Mon, 22 Jul 2024 15:41:44 +0000
Message-ID: <327291.c2243268016@nixpkgs.nixlore.dev>
In-Reply-To: <327291@nixpkgs.nixlore.dev>
References: <327291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327291#issuecomment-2243268016
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> meant that as mealie is broken because of `python-extruct` being outdated

No, mealie is broken due to `python312Packages.ldap` being in the dependency tree. Pinning to 3.11 is still necessary.
