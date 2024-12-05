From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.2.13 -> 4.3.0
Date: Thu, 05 Dec 2024 15:04:09 +0000
Message-ID: <337545.c2520567618@nixpkgs.nixlore.dev>
In-Reply-To: <337545@nixpkgs.nixlore.dev>
References: <337545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337545#issuecomment-2520567618
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny You shouldn't be required to run manual upgrade commands beyond what upstream requires you to do (and we even take care of some of the stuff like assets compilation). Using Caddy isn't supported by the module yet, so it could be the culprit here. Would you mind opening an issue and providing more details there?
