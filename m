From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: revert to original config directory (/var/lib/jellyseerr)
Date: Sun, 14 Jun 2026 18:41:03 +0000
Message-ID: <373533.c4702684763@nixpkgs.nixlore.dev>
In-Reply-To: <373533@nixpkgs.nixlore.dev>
References: <373533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373533#issuecomment-4702684763
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not apply anymore now that jellyseerr has been renamed to seerr and the config location has changed once again.
Even if it could be fixed for users with older `stateVersion`s, it has been too long for this to make sense anymore.

Closing
