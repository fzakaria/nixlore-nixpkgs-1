From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mastodon-streaming systemd unit templating
Date: Mon, 15 Apr 2024 21:08:06 +0000
Message-ID: <304368.c2057812144@nixpkgs.nixlore.dev>
In-Reply-To: <304368@nixpkgs.nixlore.dev>
References: <304368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304368#issuecomment-2057812144
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current setup was introducud in https://github.com/NixOS/nixpkgs/pull/251950#issuecomment-1732568492, see also the comment for why I didn't wan't to use the templating unit; I feel like on NixOS we have better tools for this.

What kind of additional benefits would you draw from the template unit over the current solution, except that it's just closer to upstream?
