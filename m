From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] winePackages{unstable,staging}: 9.0 -> 9.2, cleanup
Date: Fri, 09 Feb 2024 22:35:11 +0000
Message-ID: <286580.c1936693057@nixpkgs.nixlore.dev>
In-Reply-To: <286580@nixpkgs.nixlore.dev>
References: <286580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286580#issuecomment-1936693057
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC (I don't remember where I read this), the Collabora fork still has some advantages over regular Wine with Wayland (e.g., some games are perfectly playable, which isn't the case on regular Wine).
Don't know how valid this is today.

Also, I'd rather remove rather than alias to something else.
(Though that can be done in another PR.)
