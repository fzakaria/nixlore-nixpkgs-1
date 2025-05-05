From: "someone-stole-my-name" <someone-stole-my-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Mon, 05 May 2025 19:35:13 +0000
Message-ID: <403310.c2852128631@nixpkgs.nixlore.dev>
In-Reply-To: <403310@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#issuecomment-2852128631
X-GitHub-Login: someone-stole-my-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably you are right, they are not related. However what's the point of forcing the user into generating that value manually and then set the options when aMule already dynamically generates it?
> 
> Honestly I prefer leaving aMule generate it freeing the user from the burden of manually set it.

It's just a matter of taste I suppose 😅 I wanted config file to look exactly as specified by the user without hidden magic underneath. Your change forces a new `CryptoKadUDPKey` every time the config changes, right? If that works, that's fine too :)
