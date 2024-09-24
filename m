From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 Digital Clock widget is missing KDE-PIM calendar integration
Date: Tue, 24 Sep 2024 09:03:58 +0000
Message-ID: <344025.c2370696059@nixpkgs.nixlore.dev>
In-Reply-To: <344025@nixpkgs.nixlore.dev>
References: <344025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344025#issuecomment-2370696059
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess splitting up the package is the actual sensible choice. I'll have a look at how bad that could possibly be when I find the time. Could be nice to just bundle the extensions directly with their respective applications where that doesn't introduce new dependencies.
