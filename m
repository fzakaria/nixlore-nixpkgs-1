From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serial-studio: 1.1.7 -> 3.0.6 + fixes
Date: Sat, 22 Feb 2025 15:44:32 +0000
Message-ID: <383768.rc1966539357@nixpkgs.nixlore.dev>
In-Reply-To: <383768.rc1966522506@nixpkgs.nixlore.dev>
References: <383768@nixpkgs.nixlore.dev> <383768.rc1966522506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383768#discussion_r1966539357
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serial-studio/0002-Connect-Button-Fix.patch b/pkgs/by-name/se/serial-studio/0002-Connect-Button-Fix.patch

> Should we contribute this patch to upstream?

I did report this to upstream (see my updated initial post in this PR), including my fix, but I am not sure if this is going to be added as is.

They added MQTT support which supposedly requires a commercial version of QT. So I am not sure if they want to include this as is.

The main dev seems to be on a bit of a break currently, so I wouldn't count on this being resolved by upstream very soon.
