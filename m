From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-ldap: init at 2.1.1-unstable 2023-11-28
Date: Thu, 01 May 2025 16:38:39 +0000
Message-ID: <379434.c2845212182@nixpkgs.nixlore.dev>
In-Reply-To: <379434@nixpkgs.nixlore.dev>
References: <379434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379434#issuecomment-2845212182
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, hadn't updated my nixpkgs when I tested :eyes:. Was on the original revision from February that I wrote the PR with and testing had worked with that. Seems like upstream broke something in the meantime.

What can we do here? Mark the darwin-variant broken somehow? `meta.platforms = lib.platforms.linux` maybe?

Edit: Nevermind, it's not just Darwin, :face_exhaling:
