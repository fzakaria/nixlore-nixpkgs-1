From: "plredmond" <plredmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg session fails to launch, probably due to mesa 24.2.1 -> 24.2.2 update
Date: Tue, 04 Feb 2025 09:06:02 +0000
Message-ID: <342763.c2633285024@nixpkgs.nixlore.dev>
In-Reply-To: <342763@nixpkgs.nixlore.dev>
References: <342763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342763#issuecomment-2633285024
X-GitHub-Login: plredmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj hey! thank you for your super fast response! i tried out the overlay tonight, and indeed it fixes the screen tearing under the modesetting driver; it's also somewhat unstable-- it seems my graphics hardware locked up when i was switching between two xservers.. i'll be patient for the official release!
