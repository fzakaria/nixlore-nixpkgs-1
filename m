From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks not working with KDE Discover
Date: Mon, 19 Aug 2024 17:05:53 +0000
Message-ID: <335696.c2297037153@nixpkgs.nixlore.dev>
In-Reply-To: <335696@nixpkgs.nixlore.dev>
References: <335696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335696#issuecomment-2297037153
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/KDE/discover/blob/6254dd2e71c6ee847817ca05eedc5801f837548a/discover/DiscoverObject.cpp#L180-L182 indicates there's no discover backend available, which means you need to  make one available. Most likely this should be sorted by the instructions above.
