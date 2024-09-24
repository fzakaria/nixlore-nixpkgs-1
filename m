From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPTSD: Option "services.iptsd.config.Touch" is called "Touchscreen" in v3
Date: Tue, 24 Sep 2024 15:20:23 +0000
Message-ID: <344002.c2371615864@nixpkgs.nixlore.dev>
In-Reply-To: <344002@nixpkgs.nixlore.dev>
References: <344002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344002#issuecomment-2371615864
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a good way to avoid this?

My PR will fix it. You can keep using Touch and it will override whichever default is set for Touchscreen.
