From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWIthPlugin: curl for hplip-3.24.4-plugin.run returns error 403
Date: Fri, 21 Mar 2025 11:52:40 +0000
Message-ID: <391727.c2743149889@nixpkgs.nixlore.dev>
In-Reply-To: <391727@nixpkgs.nixlore.dev>
References: <391727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391727#issuecomment-2743149889
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix this by overriding the user agent as mentioned earlier.
Maybe we can use a mirror instead
https://www.openprinting.org/download/printdriver/auxfiles/HP/plugins/
