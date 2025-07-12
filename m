From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option experimentalFeatures
Date: Sat, 12 Jul 2025 16:46:00 +0000
Message-ID: <423892.c3065847641@nixpkgs.nixlore.dev>
In-Reply-To: <423892@nixpkgs.nixlore.dev>
References: <423892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423892#issuecomment-3065847641
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but if we add `services.mastodon.experimentalFeatures` here, we'd need to rename the option to `services.mastodon.settings.EXPERIMENTAL_FEATURES` shortly after.
