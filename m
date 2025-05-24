From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add configurable dataDir and user/group options
Date: Sat, 24 May 2025 05:21:55 +0000
Message-ID: <408902.c2906446006@nixpkgs.nixlore.dev>
In-Reply-To: <408902@nixpkgs.nixlore.dev>
References: <408902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408902#issuecomment-2906446006
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The simplest way, for anyone reading, is to delete the symlink at /var/lib/prowlarr, move the files in /var/lib/private/prowlarr to /var/lib/prowlarr, then recursively change their owner to 'prowlarr' (or whatever user/group you choose) with chown

I just rolled back to prior unstable.  It seems like the module will be going back to using DynamicUser - will this not break that when the update comes out?
