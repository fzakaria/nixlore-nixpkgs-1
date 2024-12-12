From: "paradx" <paradx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 not starting after upgrade to 24.11
Date: Thu, 12 Dec 2024 13:14:38 +0000
Message-ID: <361095.c2538880545@nixpkgs.nixlore.dev>
In-Reply-To: <361095@nixpkgs.nixlore.dev>
References: <361095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361095#issuecomment-2538880545
X-GitHub-Login: paradx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem with my laptop using intel onboard graphics. 

Changing `services.xserver.videoDrivers` from `intel` to `modesetting` worked for me as well.

It might be nice to add a warning during upgrade if this is a general issue with that driver?
