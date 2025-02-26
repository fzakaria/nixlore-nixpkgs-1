From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] poco: 1.13.3 -> 1.14.1; fix build with new poco in dependent packages
Date: Wed, 26 Feb 2025 06:40:15 +0000
Message-ID: <383163.c2684047134@nixpkgs.nixlore.dev>
In-Reply-To: <383163@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163#issuecomment-2684047134
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changes to Poco and CraftOS-PC lgtm, with the added note that the patch should probably be submitted upstream (the upstream maintainer generally appreciates patches like this, that fix compatibility with bleeding-edge versions of libraries and the like).

- Poco: Already upstream, that's why I was able to use `fetchpatch` in the derivation
- craftos-pc: [linked in the derivation](https://github.com/MCJack123/craftos2/issues/391)
