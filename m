From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-settings-daemon: substitute FHS paths
Date: Wed, 22 Jul 2026 16:12:06 +0000
Message-ID: <397690.c5048569268@nixpkgs.nixlore.dev>
In-Reply-To: <397690@nixpkgs.nixlore.dev>
References: <397690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397690#issuecomment-5048569268
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pop-gtk-theme depends on gtk-engine-murrine, which goes away due a dependency on GTK2.

https://github.com/NixOS/nixpkgs/pull/544598
https://github.com/NixOS/nixpkgs/issues/410814
