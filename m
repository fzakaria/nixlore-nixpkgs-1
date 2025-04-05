From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sat, 05 Apr 2025 17:35:44 +0000
Message-ID: <287923.c2781009394@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2781009394
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nice work! I'm trying this out right now
> 
> is there a way to pass the password as a file (from /run/secrets/) ?

I believe at the moment qbittorrent doesn't allow for a way to pass a password file. 

Additionally qbittorrent also uses a somewhat unique way of hashing, as described in the first post. So if we want to create a setup to pass a password file we'd also need to include the hashing part in the module.

So in short: no, not atm. But if you have any ideas how to include it, feel free to share.
