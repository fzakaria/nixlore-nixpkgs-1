From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Mon, 05 May 2025 18:58:22 +0000
Message-ID: <403310.c2852027984@nixpkgs.nixlore.dev>
In-Reply-To: <403310@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#issuecomment-2852027984
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably you are right, they are not related. However what's the point of forcing the user into generating that value manually and then set the options when aMule already dynamically generates it?

Honestly I prefer leaving aMule generate it freeing the user from the burden of manually set it.

EDIT: I believe I was wrong, probably I didn't really delete the configuration file and restarted the service, I've just tried again and that value in the configuration file is empty. However I still think that that value may be automatically generated in the pre-start script.
