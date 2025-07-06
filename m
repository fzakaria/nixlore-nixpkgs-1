From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Sun, 06 Jul 2025 13:42:36 +0000
Message-ID: <405548.c3041587674@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#issuecomment-3041587674
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it the core maintainer(s) weren't really concerned about the legal implications of unclear licenses for us packagers. It feels like an unspoken agreement that the repositories *should be* in their custom Polyform Shield fork, and they never bothered to codify it as such.

I personally wouldn't take any chances and would only label the packages with an explicit LICENSE file with `lib.licenses.amulet`, and  the others with unfree.
