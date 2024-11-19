From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: init at 2.0.0-beta.6
Date: Tue, 19 Nov 2024 23:06:44 +0000
Message-ID: <342893.c2486930651@nixpkgs.nixlore.dev>
In-Reply-To: <342893@nixpkgs.nixlore.dev>
References: <342893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342893#issuecomment-2486930651
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~hmmmmmmmm. can we use https://github.com/imsnif/synp or similar to generate the package.lock from the yarn.lock automatically during the build step so we don't have to check it in? it appears it just needs to exist here so we don't have to use yarn right?~~

nvm this looks suspiciously not possible. but maybe it can still be done by other means??
