From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytouchlinesl: init at 0.1.0
Date: Fri, 23 Aug 2024 15:08:57 +0000
Message-ID: <336794.c2307286244@nixpkgs.nixlore.dev>
In-Reply-To: <336794@nixpkgs.nixlore.dev>
References: <336794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336794#issuecomment-2307286244
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is the pre-cursor to adding a new Home Assistant integration I'm developing for the underfloor heating system.
> 
> Does the existing one, which uses https://github.com/abondoe/pytouchline, not work?

No, the two are essentially completely different. The previous one uses the local network to talk to the module, which isn't cloud connected. This is for the new, internet connected, gateway which is accessed through their cloud.
