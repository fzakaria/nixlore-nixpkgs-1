From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: drop hard dependency on openconnect and cleanup plugin handling
Date: Mon, 30 Jun 2025 06:31:50 +0000
Message-ID: <421042.c3017962273@nixpkgs.nixlore.dev>
In-Reply-To: <421042@nixpkgs.nixlore.dev>
References: <421042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421042#issuecomment-3017962273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We definitely need to communicate this properly because if I remember correctly then qt/plasma do not show proper error messages or did not the time I checked but that was some years ago and on legacy distros. I could only find out that the plugin was missing by looking at journallctl.

But nothing that blocks this PR.
