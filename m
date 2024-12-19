From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape crashes on start-up when wacom tablet is plugged
Date: Thu, 19 Dec 2024 15:51:23 +0000
Message-ID: <365168.c2554748147@nixpkgs.nixlore.dev>
In-Reply-To: <365168@nixpkgs.nixlore.dev>
References: <365168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365168#issuecomment-2554748147
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we close this issue then or should we try to backport the update and only then close the issue?

Hi @Luflosi ,

Well...I'm relatively new to NixOS, I mean I don't know if Inkscape-1.4 is finally going to make its way into 24.11 or will it debut later into 25.05 (how can this be known?).

If it's the latter I think we should try to backport or at least give users a message with the tip that first they have to unplug then start Inkscape and then replug the tablet. In the other case it's a matter of time for Inkscape to enter into the 24.11 world.
