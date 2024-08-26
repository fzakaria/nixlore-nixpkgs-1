From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove srgom
Date: Mon, 26 Aug 2024 15:53:13 +0000
Message-ID: <337369.c2310534372@nixpkgs.nixlore.dev>
In-Reply-To: <337369@nixpkgs.nixlore.dev>
References: <337369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337369#issuecomment-2310534372
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes some packages are maintained by multiple silent maintainers. It can create some strange dependency trees.

Other times some packages are being modified on Staging.

Further, some people want to adopt some packages, and I prefer to detach them so that they cam be adopted independently.

Because of this and other minor annoying things, I prefer to delete entries in maintainers set a bit later.
