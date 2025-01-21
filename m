From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Tue, 21 Jan 2025 12:08:03 +0000
Message-ID: <367433.r2564414898@nixpkgs.nixlore.dev>
In-Reply-To: <367433@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#pullrequestreview-2564414898
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works as expected, thanks :+1: 

No approval yet though because

* I think a brief entry in the release notes makes sense (I'm probably not the only one with a heavily configured Nextcloud and I had to adjust some parts of my config. Doesn't need much detail in this case, but I'd like to see it mentioned nonetheless)
* The notify_push thing I don't know much abotu is still unresolved (https://github.com/NixOS/nixpkgs/pull/367433/files#r1895052681): cc @SuperSandro2000 @dasj @helsinki-Jo 

Also cc @britter @dotlambda you may also be interested in taking a look.
