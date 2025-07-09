From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Wed, 09 Jul 2025 15:41:29 +0000
Message-ID: <413422.r3002065613@nixpkgs.nixlore.dev>
In-Reply-To: <413422@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#pullrequestreview-3002065613
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must say that I'm not very comfortable in doing this: first of all, this is clearly managing the state instead of the configuration of Nextcloud (I know that the boundaries are blurry in the case of Nextcloud). And the code for this is yet another bash monstrosity we have to maintain.

On top of that, I don't really understand the use-case for this: the iteration cycle for enabling/disabling single apps in contrast to clicking a button in the admin UI is pretty huge I'd argue.
