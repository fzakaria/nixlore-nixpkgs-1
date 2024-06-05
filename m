From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libeduvpn-common: 1.2.1 -> 2.0.1 and eduvpn-client: 4.2.1 -> 4.3.0
Date: Wed, 05 Jun 2024 08:34:33 +0000
Message-ID: <317385.c2149210910@nixpkgs.nixlore.dev>
In-Reply-To: <317385@nixpkgs.nixlore.dev>
References: <317385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317385#issuecomment-2149210910
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure why the client now needs the postInstall thing, but the folders are not copied to the right place else, maybe you @jwijenbergh have a better idea what is happening there.

Yeah I think my setup.cfg was not completely correct here, does it work without changes with this patch? https://github.com/eduvpn/python-eduvpn-client/pull/595. If so I can tag 4.3.1 for you
