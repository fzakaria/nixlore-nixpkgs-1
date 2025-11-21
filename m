From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] feat(node-packages): verdaccio
Date: Fri, 21 Nov 2025 14:24:57 +0000
Message-ID: <398441.c3563236479@nixpkgs.nixlore.dev>
In-Reply-To: <398441@nixpkgs.nixlore.dev>
References: <398441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398441#issuecomment-3563236479
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this now and it works. At least, it starts and I can access the WebUI. I would like to add a plugin though, this one https://github.com/deeplay-io/verdaccio-openid-connect/tree/master. How would you approach this? I suppose I need to create a derivation for it but then what? How do I make it available or discoverable by Verdaccio?
