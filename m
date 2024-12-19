From: "xaiyadev" <xaiyadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modules/firefly-iii: dormant cache prevents updating
Date: Thu, 19 Dec 2024 17:55:30 +0000
Message-ID: <346864.c2555417879@nixpkgs.nixlore.dev>
In-Reply-To: <346864@nixpkgs.nixlore.dev>
References: <346864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346864#issuecomment-2555417879
X-GitHub-Login: xaiyadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is weird...
When I setup dataDir it creates the 'storage' directory but not the cache one.

And it still does create the /var/lib 'storage' and cache folder...

And then the "class not found" error shows up too, when not setting Datadir it does not...
