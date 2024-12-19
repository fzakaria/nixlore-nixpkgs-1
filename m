From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: don't add extra names to ::1
Date: Thu, 19 Dec 2024 12:46:37 +0000
Message-ID: <362132.c2553762951@nixpkgs.nixlore.dev>
In-Reply-To: <362132@nixpkgs.nixlore.dev>
References: <362132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362132#issuecomment-2553762951
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. Perhaps the time has come to change it, especially since we're near the start of a release cycle.  The conclusion I'd come to years ago (and mostly forgotten until now) is that it's impossible to have net-utils's hostname implementation working, and correctly formatted hosts file.
